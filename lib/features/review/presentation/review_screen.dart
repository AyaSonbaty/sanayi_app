import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/review_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/rating_input.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../booking/application/booking_providers.dart';
import '../../booking/data/booking_repository.dart';
import '../../booking/domain/booking_models.dart';
import '../../discovery/application/discovery_providers.dart';
import '../data/review_repository.dart';

/// الحالات الأربع للشاشة، والسيرفر هو اللي بيحدد أنهي واحدة (من قايمة `actions` ووجود التقييم):
/// إرسال جديد، تعديل خلال 7 أيام، عرض فقط بعد انتهاء المهلة، أو غير متاح.
enum _Mode { create, edit, expired, unavailable }

/// تقييم الصنايعي بعد اكتمال الحجز. بترجّع true لما التقييم يتغيّر.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  static const _maxComment = 300;

  final _comment = TextEditingController();

  BookingDetail? _detail;
  ApiException? _loadError;
  ApiException? _saveError;
  int _rating = 0;
  bool _submitted = false;
  bool _busy = false;
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final detail = await ref.read(bookingRepositoryProvider).get(widget.bookingId);
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _loadError = null;
        final review = detail.review;
        if (review != null) {
          _rating = review.rating;
          _comment.text = review.comment ?? '';
        }
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _loadError = e);
    }
  }

  Future<void> _retry() {
    setState(() => _loadError = null);
    return _load();
  }

  _Mode _modeOf(BookingDetail d) {
    if (d.viewerIsWorker || d.status != BookingStatus.completed) {
      return _Mode.unavailable;
    }
    if (d.review == null) {
      return d.can(BookingActions.review) ? _Mode.create : _Mode.unavailable;
    }
    return d.can(BookingActions.editReview) ? _Mode.edit : _Mode.expired;
  }

  /// التقييم غيّر متوسط الصنايعي: قوايم البحث والرئيسية وتقييماته تتحمّل من جديد.
  void _refreshRatings() {
    ref.invalidate(topWorkersProvider);
    ref.invalidate(workerSearchProvider);
    ref.invalidate(workerReviewsProvider);
  }

  Future<void> _submit(_Mode mode) async {
    setState(() {
      _submitted = true;
      _saveError = null;
    });
    if (_rating < 1) return;

    final text = _comment.text.trim();
    final comment = text.isEmpty ? null : text;

    setState(() => _busy = true);
    try {
      final repo = ref.read(reviewRepositoryProvider);
      final updated = mode == _Mode.create
          ? await repo.create(widget.bookingId, rating: _rating, comment: comment)
          : await repo.update(widget.bookingId, rating: _rating, comment: comment);
      if (!mounted) return;

      refreshBookingData(ref);
      _refreshRatings();

      if (mode == _Mode.create) {
        setState(() {
          _detail = updated;
          _busy = false;
          _sent = true;
        });
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.rvEditSaved)));
      context.pop(true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _saveError = e;
      });
      // الحالة اتغيّرت من ناحية السيرفر (مهلة خلصت، أو تقييم اتبعت قبل كده): نجيب الحالة الحقيقية.
      if (e.code == ReviewCodes.alreadyExists ||
          e.code == ReviewCodes.editExpired ||
          e.code == ReviewCodes.notAllowed ||
          e.statusCode == 404) {
        _load();
      }
    }
  }

  String _leftText(AppLocalizations l10n, int days) {
    if (days <= 1) return l10n.rvLeftOne;
    if (days == 2) return l10n.rvLeftTwo;
    return l10n.rvLeftMany(days);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final detail = _detail;

    if (detail == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.rvTitle)),
        body: _loadError == null
            ? const LoadingView()
            : LoadErrorView(error: _loadError!, onRetry: _retry),
      );
    }

    final mode = _modeOf(detail);
    if (_sent) return _buildSent(detail);

    if (mode == _Mode.unavailable) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.rvTitle)),
        body: EmptyState(
          icon: Icons.lock_outline_rounded,
          title: l10n.rvUnavailableTitle,
          body: l10n.rvUnavailableBody,
          actionLabel: l10n.rvBackToBooking,
          onAction: () => context.pop(),
        ),
      );
    }

    return _buildForm(detail, mode);
  }

  // ───────────────────────────────────────────── الفورم (إرسال / تعديل / عرض فقط)

  Widget _buildForm(BookingDetail detail, _Mode mode) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final readOnly = mode == _Mode.expired;
    final review = detail.review;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rvTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          _WorkerCard(detail: detail),
          const SizedBox(height: AppSpacing.s2),
          if (mode == _Mode.edit && review != null) ...[
            NoticeBanner(
              kind: NoticeKind.success,
              icon: Icons.info_outline_rounded,
              message: '${l10n.rvEditInfo} ${_leftText(l10n, review.editDaysLeft)}',
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (mode == _Mode.expired) ...[
            NoticeBanner(
              kind: NoticeKind.success,
              icon: Icons.info_outline_rounded,
              message: l10n.rvExpiredInfo,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (_saveError != null) ...[
            NoticeBanner(message: reviewErrorText(l10n, _saveError!)),
            const SizedBox(height: AppSpacing.s2),
          ],
          Text(
            readOnly ? l10n.rvYourRating : l10n.rvRateLabel,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.half),
          Row(
            children: [
              if (readOnly)
                RatingStars(rating: _rating.toDouble(), size: 32)
              else
                RatingInput(
                  value: _rating,
                  enabled: !_busy,
                  onChanged: (value) => setState(() => _rating = value),
                ),
              const SizedBox(width: AppSpacing.s1),
              if (_rating > 0)
                Text(l10n.rvOutOf(_rating), style: theme.textTheme.bodyMedium),
            ],
          ),
          if (_submitted && _rating < 1)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.half),
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 18, color: scheme.error),
                  const SizedBox(width: AppSpacing.half + 2),
                  Expanded(
                    child: Text(
                      l10n.rvRatingRequired,
                      style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.s2),
          if (readOnly)
            _ReadOnlyComment(comment: (review?.comment ?? '').trim())
          else
            CounterTextField(
              label: l10n.rvCommentLabel,
              hint: l10n.rvCommentHint,
              helper: l10n.rvCommentHelper(_maxComment),
              controller: _comment,
              maxLength: _maxComment,
              enabled: !_busy,
            ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: readOnly
            ? [
                BusyButton(
                  label: l10n.rvBackToBooking,
                  style: BusyButtonStyle.outlined,
                  onPressed: () => context.pop(),
                ),
              ]
            : [
                Text(
                  l10n.rvNote,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
                ),
                const SizedBox(height: AppSpacing.s1),
                BusyButton(
                  label: mode == _Mode.create ? l10n.rvSend : l10n.rvSaveEdit,
                  busyLabel: mode == _Mode.create ? l10n.rvSending : l10n.rvSaving,
                  isBusy: _busy,
                  onPressed: () => _submit(mode),
                ),
              ],
      ),
    );
  }

  // ───────────────────────────────────────────── «تم إرسال تقييمك»

  Widget _buildSent(BookingDetail detail) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rvTitle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.formPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 36,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(
                l10n.rvSentTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.s1),
              Text(
                l10n.rvSentBody,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
              const SizedBox(height: AppSpacing.s3),
              RatingStars(rating: _rating.toDouble(), size: 32),
              const SizedBox(height: AppSpacing.half),
              Text(l10n.rvOutOf(_rating), style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          BusyButton(
            label: l10n.rvBackToBooking,
            onPressed: () => context.pop(true),
          ),
          const SizedBox(height: AppSpacing.s1),
          TextButton(
            onPressed: () => context.go(AppRoutes.bookings),
            child: Text(l10n.rvViewAllBookings),
          ),
        ],
      ),
    );
  }
}

/// بطاقة الصنايعي: دايرة بالحرف الأول، الاسم، و«التصنيف · وصف الحجز».
class _WorkerCard extends StatelessWidget {
  const _WorkerCard({required this.detail});

  final BookingDetail detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final name = detail.counterpart.name;

    return OutlinedCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: scheme.primaryContainer,
            child: Icon(
              Icons.person_outline_rounded,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  '${detail.categoryName(arabic: arabic)} · ${detail.description}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadOnlyComment extends StatelessWidget {
  const _ReadOnlyComment({required this.comment});

  final String comment;

  @override
  Widget build(BuildContext context) {
    if (comment.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);

    return OutlinedCard(
      child: Text(comment, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
    );
  }
}
