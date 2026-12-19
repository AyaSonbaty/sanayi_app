import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/booking_status_chip.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/booking_providers.dart';
import '../data/booking_repository.dart';
import '../domain/booking_models.dart';
import 'booking_labels.dart';
import 'booking_photos_section.dart';
import 'booking_sheets.dart';
import 'booking_timeline.dart';
import 'contact_actions.dart';

/// تفاصيل الحجز: شاشة واحدة للعميل («تفاصيل الحجز») والصنايعي («تفاصيل الطلب»).
/// الأزرار بتتحدد من قايمة `actions` اللي السيرفر بيبعتها، فالتطبيق ما بيخمّنش قواعد الحالات.
class BookingDetailScreen extends ConsumerStatefulWidget {
  const BookingDetailScreen({
    super.key,
    required this.bookingId,
    this.forWorker = false,
  });

  final String bookingId;

  /// بيحدد عنوان الشاشة لحد ما التفاصيل توصل (بعدها الدور بيجي من السيرفر).
  final bool forWorker;

  @override
  ConsumerState<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends ConsumerState<BookingDetailScreen> {
  BookingDetail? _detail;
  ApiException? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final detail = await ref.read(bookingRepositoryProvider).get(widget.bookingId);
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _error = null;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
    }
  }

  Future<void> _retry() {
    setState(() => _error = null);
    return _load();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// بينفّذ إجراء على الحجز: الزرار يتقفل، والرد الجديد يحل محل التفاصيل، والقوايم تتحدّث.
  Future<void> _run(
    Future<BookingDetail> Function() action,
    String doneMessage,
  ) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final updated = await action();
      if (!mounted) return;
      setState(() {
        _detail = updated;
        _busy = false;
      });
      refreshBookingData(ref);
      _snack(doneMessage);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      _snack(bookingErrorText(context.l10n, e));
      // الحجز اتغيّر من الطرف التاني (أو اتمسح): نجيب الحالة الحقيقية.
      if (e.code == BookingCodes.invalidTransition || e.statusCode == 404) {
        _load();
      }
    }
  }

  BookingRepository get _repo => ref.read(bookingRepositoryProvider);

  /// شاشة التقييم (إرسال أو تعديل). لما نرجع بنحمّل الحجز من جديد علشان الزرار والتقييم يتحدّثوا.
  Future<void> _openReview(BookingDetail d) async {
    await context.push<bool>(AppRoutes.bookingReview(d.id));
    if (!mounted) return;
    await _load();
  }

  // ───────────────────────────────────────────── الإجراءات

  Future<void> _accept(BookingDetail d) =>
      _run(() => _repo.accept(d.id), context.l10n.bkDoneAccepted);

  Future<void> _start(BookingDetail d) =>
      _run(() => _repo.start(d.id), context.l10n.bkDoneStarted);

  Future<void> _complete(BookingDetail d) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.bkCompleteTitle,
      body: l10n.bkCompleteBody,
      confirmLabel: l10n.bkCompleteConfirm,
    );
    if (!confirmed || !mounted) return;
    await _run(() => _repo.complete(d.id), l10n.bkDoneCompleted);
  }

  Future<void> _cancelPending(BookingDetail d) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.bkCancelPendingTitle,
      body: l10n.bkCancelPendingBody,
      confirmLabel: l10n.bkCancelRequest,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() => _repo.cancel(d.id), l10n.bkDoneCancelled);
  }

  Future<void> _cancelAccepted(BookingDetail d) async {
    final l10n = context.l10n;
    final isWorker = d.viewerIsWorker;

    final reason = await showReasonSheet(
      context,
      ReasonSheetConfig(
        title: isWorker ? l10n.bkWorkerCancelTitle : l10n.bkCustomerCancelTitle,
        body: isWorker ? l10n.bkWorkerCancelBody : l10n.bkCustomerCancelBody,
        presets: isWorker
            ? [
                l10n.bkWorkerCancelReason1,
                l10n.bkWorkerCancelReason2,
                l10n.bkWorkerCancelReason3,
              ]
            : [
                l10n.bkCustomerCancelReason1,
                l10n.bkCustomerCancelReason2,
                l10n.bkCustomerCancelReason3,
              ],
        otherLabel: isWorker ? l10n.bkReasonOtherShort : l10n.bkReasonOther,
        choiceError: l10n.bkCancelChoiceError,
        otherHint: l10n.bkReasonOtherHint,
        otherError: l10n.bkReasonOtherError,
        confirmLabel: l10n.bkCancelConfirm,
      ),
    );
    if (reason == null || !mounted) return;
    await _run(() => _repo.cancel(d.id, reason: reason), l10n.bkDoneCancelled);
  }

  Future<void> _reject(BookingDetail d) async {
    final l10n = context.l10n;

    final reason = await showReasonSheet(
      context,
      ReasonSheetConfig(
        title: l10n.bkRejectTitle,
        body: l10n.bkRejectBody,
        presets: [
          l10n.bkRejectReason1,
          l10n.bkRejectReason2,
          l10n.bkRejectReason3,
        ],
        otherLabel: l10n.bkReasonOtherShort,
        choiceError: l10n.bkRejectChoiceError,
        otherHint: l10n.bkReasonOtherHint,
        otherError: l10n.bkRejectOtherError,
        confirmLabel: l10n.bkRejectConfirm,
      ),
    );
    if (reason == null || !mounted) return;
    await _run(() => _repo.reject(d.id, reason), l10n.bkDoneRejected);
  }

  Future<void> _openReport(BookingDetail d) async {
    final route = d.viewerIsWorker
        ? AppRoutes.workerRequestReport(d.id)
        : AppRoutes.bookingReport(d.id);
    final sent = await context.push<bool>(route);
    if (!mounted) return;
    if (sent == true) _snack(context.l10n.rpSentSnack);
    // الحالة ممكن تكون اتغيّرت أثناء كتابة البلاغ (مثلًا اكتمل الحجز).
    _load();
  }

  // ───────────────────────────────────────────── العرض

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final detail = _detail;
    final forWorker = detail?.viewerIsWorker ?? widget.forWorker;

    final Widget body;
    if (detail == null) {
      body = _error != null
          ? LoadErrorView(error: _error!, onRetry: _retry)
          : const LoadingView();
    } else {
      body = RefreshIndicator(onRefresh: _load, child: _content(context, detail));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(forWorker ? l10n.bkDetailTitleWorker : l10n.bkDetailTitleCustomer),
      ),
      body: body,
      bottomNavigationBar: detail == null ? null : _actionBar(context, detail),
    );
  }

  Widget _content(BuildContext context, BookingDetail d) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final isWorker = d.viewerIsWorker;

    final phone = d.counterpart.phone;
    final lockedText = d.status == BookingStatus.pending
        ? l10n.bkPhoneLockedPending
        : l10n.bkContactHidden;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        _StatusBanner(
          status: d.status,
          message: bookingStatusMessage(l10n, d.status, forWorker: isWorker),
        ),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.s1),
          NoticeBanner(
            message: _error!.isOffline ? l10n.wkOffline : l10n.pagedStale,
            kind: NoticeKind.info,
            icon: _error!.isOffline ? Icons.wifi_off_rounded : null,
            actionLabel: l10n.wkRetry,
            onAction: _retry,
          ),
        ],
        const SizedBox(height: AppSpacing.s2),
        OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(
                      categoryIcon(d.categoryIcon),
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s1 + AppSpacing.half),
                  Expanded(
                    child: Text(
                      d.categoryName(arabic: arabic),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s1),
              InfoRow(
                label: isWorker ? l10n.bkRowCustomer : l10n.bkRowWorker,
                value: d.counterpart.name,
              ),
              InfoRow(
                label: bookingDateLabel(l10n, d.status, detail: true),
                value: formatBookingMoment(d.displayDate, arabic: arabic),
              ),
              InfoRow(label: l10n.bkRowArea, value: d.areaName(arabic: arabic)),
              if (!isWorker)
                InfoRow(label: l10n.bkRowPrice, value: l10n.custPriceFrom(d.priceFrom)),
              if (d.address != null && d.address!.isNotEmpty)
                InfoRow(label: l10n.bkRowAddress, value: d.address!),
              const Divider(height: AppSpacing.s3),
              Text(
                isWorker ? l10n.bkRowPhoneCustomer : l10n.bkRowPhoneWorker,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.half + 2),
              if (phone != null && phone.isNotEmpty)
                ContactActions(storedPhone: phone)
              else
                Row(
                  children: [
                    Icon(Icons.lock_outline_rounded,
                        size: 18, color: scheme.onSurfaceVariant),
                    const SizedBox(width: AppSpacing.s1),
                    Expanded(
                      child: Text(lockedText, style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              if (isWorker && d.address == null) ...[
                const SizedBox(height: AppSpacing.s1),
                Row(
                  children: [
                    Icon(Icons.lock_outline_rounded,
                        size: 18, color: scheme.onSurfaceVariant),
                    const SizedBox(width: AppSpacing.s1),
                    Expanded(
                      child: Text(
                        d.status == BookingStatus.pending
                            ? l10n.bkWorkerLockNote
                            : l10n.bkContactHidden,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        _TextBox(
          title: isWorker ? l10n.bkBoxCustomerDescription : l10n.bkBoxDescription,
          text: d.description,
        ),
        if (d.photos.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          BookingPhotosBox(bookingId: d.id, photos: d.photos),
        ],
        if (d.status == BookingStatus.rejected &&
            (d.rejectReason ?? '').trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          _TextBox(
            title: isWorker ? l10n.bkBoxRejectReasonWorker : l10n.bkBoxRejectReasonCustomer,
            text: d.rejectReason!.trim(),
            status: BookingStatus.rejected,
          ),
        ],
        if (d.status == BookingStatus.cancelled &&
            (d.cancelReason ?? '').trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          _TextBox(
            title: _cancelTitle(context, d),
            text: d.cancelReason!.trim(),
            status: BookingStatus.cancelled,
          ),
        ],
        if (d.review != null) ...[
          const SizedBox(height: AppSpacing.s2),
          _ReviewBox(review: d.review!, forWorker: isWorker),
        ],
        const SizedBox(height: AppSpacing.s3),
        BookingTimeline(events: d.events, forWorker: isWorker),
        const SizedBox(height: AppSpacing.s2),
      ],
    );
  }

  /// «سبب الإلغاء · العميل» أو «سبب الإلغاء · الصنايعي»: الطرفين يعرفوا مين اللي ألغى.
  String _cancelTitle(BuildContext context, BookingDetail d) {
    final l10n = context.l10n;
    final who = d.cancelledByRole == 'Worker' ? l10n.bkRoleWorker : l10n.bkRoleCustomer;
    return l10n.bkBoxCancelReason(who);
  }

  // ───────────────────────────────────────────── شريط الأزرار

  Widget? _actionBar(BuildContext context, BookingDetail d) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final children = <Widget>[];

    void add(Widget widget) {
      if (children.isNotEmpty) children.add(const SizedBox(height: AppSpacing.s1));
      children.add(widget);
    }

    if (d.viewerIsWorker) {
      switch (d.status) {
        case BookingStatus.pending:
          if (d.can(BookingActions.accept)) {
            add(BusyButton(
              label: l10n.bkAcceptRequest,
              busyLabel: l10n.bkWorking,
              isBusy: _busy,
              onPressed: () => _accept(d),
            ));
          }
          if (d.can(BookingActions.reject)) {
            add(BusyButton(
              label: l10n.bkRejectRequest,
              style: BusyButtonStyle.destructive,
              onPressed: _busy ? null : () => _reject(d),
            ));
          }
        case BookingStatus.accepted:
          if (d.can(BookingActions.start)) {
            add(BusyButton(
              label: l10n.bkStartWork,
              busyLabel: l10n.bkWorking,
              isBusy: _busy,
              onPressed: () => _start(d),
            ));
          }
          if (d.can(BookingActions.cancel)) {
            add(BusyButton(
              label: l10n.bkCancelRequestWorker,
              style: BusyButtonStyle.destructive,
              onPressed: _busy ? null : () => _cancelAccepted(d),
            ));
          }
        case BookingStatus.inProgress:
          if (d.can(BookingActions.complete)) {
            add(BusyButton(
              label: l10n.bkCompleteWork,
              busyLabel: l10n.bkWorking,
              isBusy: _busy,
              onPressed: () => _complete(d),
            ));
          }
          if (d.can(BookingActions.report)) {
            add(TextButton(
              onPressed: _busy ? null : () => _openReport(d),
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
              ),
              child: Text(l10n.bkReportProblem),
            ));
          }
        case BookingStatus.completed:
        case BookingStatus.rejected:
        case BookingStatus.cancelled:
          break;
      }
    } else {
      switch (d.status) {
        case BookingStatus.pending:
          if (d.can(BookingActions.cancel)) {
            add(BusyButton(
              label: l10n.bkCancelRequest,
              busyLabel: l10n.bkWorking,
              style: BusyButtonStyle.destructive,
              isBusy: _busy,
              onPressed: () => _cancelPending(d),
            ));
          }
        case BookingStatus.accepted:
          if (d.can(BookingActions.cancel)) {
            add(BusyButton(
              label: l10n.bkCancelBooking,
              busyLabel: l10n.bkWorking,
              style: BusyButtonStyle.destructive,
              isBusy: _busy,
              onPressed: () => _cancelAccepted(d),
            ));
          }
        case BookingStatus.inProgress:
          add(Text(
            l10n.bkNoCancelNote,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ));
          if (d.can(BookingActions.report)) {
            add(BusyButton(
              label: l10n.bkReportProblem,
              style: BusyButtonStyle.outlined,
              onPressed: _busy ? null : () => _openReport(d),
            ));
          }
        case BookingStatus.completed:
          if (d.can(BookingActions.review)) {
            add(BusyButton(
              label: l10n.bkRateWorker,
              onPressed: () => _openReview(d),
            ));
          } else if (d.can(BookingActions.editReview)) {
            add(BusyButton(
              label: l10n.rvEditButton,
              style: BusyButtonStyle.outlined,
              onPressed: () => _openReview(d),
            ));
          }
        case BookingStatus.rejected:
        case BookingStatus.cancelled:
          add(BusyButton(
            label: l10n.bkFindAnother,
            onPressed: () => context.push(AppRoutes.workers),
          ));
      }
    }

    if (children.isEmpty) return null;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.formPadding),
          child: Column(mainAxisSize: MainAxisSize.min, children: children),
        ),
      ),
    );
  }
}

/// شريط الحالة فوق: أيقونة واسم الحالة والرسالة، بلون الحالة.
class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.status, required this.message});

  final BookingStatus status;
  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final color = bookingStatusColor(context, status);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s2),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(bookingStatusIcon(status), color: color.foreground),
          const SizedBox(width: AppSpacing.s1),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bookingStatusLabel(l10n, status),
                  style: theme.textTheme.titleSmall?.copyWith(color: color.foreground),
                ),
                const SizedBox(height: AppSpacing.half),
                Text(
                  message,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: color.foreground, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// صندوق عنوان ونص (وصف المشكلة، سبب الرفض، سبب الإلغاء). [status] بيلوّنه لو متحدد.
class _TextBox extends StatelessWidget {
  const _TextBox({required this.title, required this.text, this.status});

  final String title;
  final String text;
  final BookingStatus? status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = status == null ? null : bookingStatusColor(context, status!);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(color: color?.foreground),
        ),
        const SizedBox(height: AppSpacing.half + 2),
        Text(
          text,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: color?.foreground, height: 1.5),
        ),
      ],
    );

    if (color == null) return OutlinedCard(child: content);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s2),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: content,
    );
  }
}

class _ReviewBox extends StatelessWidget {
  const _ReviewBox({required this.review, required this.forWorker});

  final BookingReview review;
  final bool forWorker;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final comment = (review.comment ?? '').trim();

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            forWorker ? l10n.bkBoxReviewWorker : l10n.bkBoxReviewCustomer,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.half + 2),
          RatingStars(rating: review.rating.toDouble()),
          if (comment.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.half + 2),
            Text(comment, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
          ],
        ],
      ),
    );
  }
}
