import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/booking_status_chip.dart';
import '../../../shared/widgets/paged_list_body.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../booking/presentation/booking_sheets.dart';
import '../application/admin_report_providers.dart';
import '../data/admin_report_repository.dart';
import '../domain/admin_report_models.dart';

/// بلاغات المشاكل اللي بيبعتها العملاء والصنايعية من الحجز الجاري. الأدمن بيقرا البلاغ
/// وبيقدر يوقف حساب الطرف المُبلَّغ عنه (أو يرجّعه). الحساب الموقوف مابيدخلش ولا بيظهر في البحث.
class AdminReportsScreen extends ConsumerStatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  ConsumerState<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends ConsumerState<AdminReportsScreen> {
  /// الحساب اللي بنغيّر حالته دلوقتي (زرار الكارت بيتقفل).
  String? _busyUserId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // أول زيارة بتتحمّل لوحدها. لو القايمة محمّلة من زيارة قبل كده نحدّثها.
      final state = ref.read(adminReportsProvider);
      if (state.loaded && !state.isLoading) {
        ref.read(adminReportsProvider.notifier).reload();
      }
    });
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// إيقاف أو إعادة تفعيل حساب الطرف [party]، بعد تأكيد.
  Future<void> _toggle(AdminReportParty party) async {
    if (_busyUserId != null) return;

    final l10n = context.l10n;
    final suspend = party.isActive;

    final confirmed = await showConfirmDialog(
      context,
      title: suspend ? l10n.adSuspendTitle : l10n.adReactivateTitle,
      body: suspend
          ? l10n.adSuspendBody(party.name)
          : l10n.adReactivateBody(party.name),
      confirmLabel: suspend ? l10n.adSuspendConfirm : l10n.adReactivateConfirm,
      cancelLabel: l10n.adCancel,
      destructive: suspend,
    );
    if (!confirmed || !mounted) return;

    setState(() => _busyUserId = party.userId);
    final repo = ref.read(adminReportRepositoryProvider);
    try {
      if (suspend) {
        await repo.suspend(party.userId);
      } else {
        await repo.reactivate(party.userId);
      }
      if (!mounted) return;
      setState(() => _busyUserId = null);
      _snack(suspend ? l10n.adSuspendDone : l10n.adReactivateDone);
      // نفس الحساب ممكن يكون في أكتر من بلاغ: نحمّل القايمة من جديد.
      await ref.read(adminReportsProvider.notifier).reload();
    } on ApiException {
      if (!mounted) return;
      setState(() => _busyUserId = null);
      _snack(l10n.adActionFailed);
    }
  }

  List<Widget> _rows(BuildContext context, List<AdminReport> items) => [
        for (final report in items) ...[
          _ReportCard(
            report: report,
            busy: _busyUserId == report.reported.userId,
            locked: _busyUserId != null,
            onToggle: () => _toggle(report.reported),
          ),
          rowGap,
        ],
      ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(adminReportsProvider);
    final notifier = ref.read(adminReportsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adReportsTitle)),
      body: PagedListBody<AdminReport>(
        state: state,
        onRefresh: notifier.reload,
        onLoadMore: notifier.loadMore,
        rowsBuilder: _rows,
        emptyBuilder: (context) => EmptyState(
          icon: Icons.flag_outlined,
          title: l10n.adReportsEmptyTitle,
          body: l10n.adReportsEmptyBody,
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    required this.report,
    required this.busy,
    required this.locked,
    required this.onToggle,
  });

  final AdminReport report;

  /// الزرار ده هو اللي شغّال دلوقتي.
  final bool busy;

  /// في كارت تاني شغّال: الزرار ده يتقفل برضه.
  final bool locked;
  final VoidCallback onToggle;

  String _roleLabel(BuildContext context, AdminReportParty party) {
    final l10n = context.l10n;
    return party.isWorker ? l10n.bkRoleWorker : l10n.bkRoleCustomer;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final reported = report.reported;

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.flag_outlined, color: scheme.error),
              const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: Text(
                  report.categoryName(arabic: arabic),
                  style: theme.textTheme.titleSmall,
                ),
              ),
              Text(
                formatCairoDate(report.createdAt, arabic: arabic),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.half),
          InfoRow(
            label: l10n.adReportFrom,
            value:
                '${report.reporter.name} · ${_roleLabel(context, report.reporter)}',
          ),
          InfoRow(
            label: l10n.adReportAbout,
            value: '${reported.name} · ${_roleLabel(context, reported)}',
          ),
          if (reported.isDeleted || reported.isSuspended) ...[
            const SizedBox(height: AppSpacing.half),
            _StateChip(
              icon: reported.isDeleted
                  ? Icons.person_off_outlined
                  : Icons.block_rounded,
              label: reported.isDeleted
                  ? l10n.adReportDeleted
                  : l10n.adReportSuspended,
            ),
          ],
          const Divider(height: AppSpacing.s3),
          Text(l10n.adReportMessage, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.half + 2),
          Text(
            report.message,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(l10n.adReportBooking, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.half + 2),
          Text(
            report.bookingDescription,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.s1),
          BookingStatusChip(
            status: report.status,
            label: bookingStatusLabel(l10n, report.status),
          ),
          // حساب محذوف: مفيش إجراء. غير كده زرار واحد حسب الحالة الحالية.
          if (!reported.isDeleted) ...[
            const SizedBox(height: AppSpacing.s2),
            BusyButton(
              label: reported.isActive
                  ? l10n.adSuspendAction
                  : l10n.adReactivateAction,
              busyLabel: l10n.bkWorking,
              isBusy: busy,
              style: reported.isActive
                  ? BusyButtonStyle.destructive
                  : BusyButtonStyle.outlined,
              onPressed: locked ? null : onToggle,
            ),
          ],
        ],
      ),
    );
  }
}

/// «الحساب موقوف» أو «الحساب محذوف»: أيقونة ونص مع لون، مش لون لوحده.
class _StateChip extends StatelessWidget {
  const _StateChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s1 + AppSpacing.half,
        vertical: AppSpacing.half + 2,
      ),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.onErrorContainer),
          const SizedBox(width: AppSpacing.half + 2),
          Text(
            label,
            style: theme.textTheme.labelMedium
                ?.copyWith(color: scheme.onErrorContainer),
          ),
        ],
      ),
    );
  }
}
