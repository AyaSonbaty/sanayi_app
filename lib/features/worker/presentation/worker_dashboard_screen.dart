import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/verification_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../domain/worker_models.dart';

/// لوحة الصنايعي. قبل التوثيق: نسخة محدودة (تنبيه الحالة وأعداد صفر وحالة فاضية).
/// بعد التوثيق: الأعداد الحقيقية. شاشة الطلبات نفسها بتتبني في المرحلة 3.
class WorkerDashboardScreen extends ConsumerWidget {
  const WorkerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final load = ref.watch(workerDashboardProvider);
    final data = load.data;

    final Widget body;
    if (data == null) {
      body = load.error != null
          ? LoadErrorView(
              error: load.error!,
              onRetry: () => ref.read(workerDashboardProvider.notifier).reload(),
            )
          : const LoadingView();
    } else if (data.status == VerificationStatus.draft) {
      // لسه ما كمّلش ملفه: نبدأ بخطوات التسجيل.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.workerOnboardingStep(1));
      });
      body = const LoadingView();
    } else {
      body = RefreshIndicator(
        onRefresh: () => ref.read(workerDashboardProvider.notifier).reload(),
        child: _DashboardContent(data: data),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wkNavDashboard)),
      body: body,
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.data});

  final WorkerDashboard data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final approved = data.status == VerificationStatus.approved;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.wdGreeting(data.displayName),
                style: theme.textTheme.headlineSmall,
              ),
            ),
            if (approved) ...[
              const SizedBox(width: AppSpacing.s1),
              VerificationChip(
                status: VerificationStatus.approved,
                label: l10n.wdVerifiedBadge,
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.s3),
        if (!approved) ...[
          _LimitedBanner(status: data.status),
          const SizedBox(height: AppSpacing.s3),
        ],
        Row(
          children: [
            Expanded(
              child: _CountCard(
                icon: Icons.mark_email_unread_rounded,
                label: l10n.wdNewRequests,
                count: data.newRequests,
              ),
            ),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: _CountCard(
                icon: Icons.thumb_up_alt_rounded,
                label: l10n.wdAcceptedRequests,
                count: data.acceptedRequests,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s1),
        Row(
          children: [
            Expanded(
              child: _CountCard(
                icon: Icons.construction_rounded,
                label: l10n.wdInProgressRequests,
                count: data.inProgressRequests,
              ),
            ),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: _CountCard(
                icon: Icons.task_alt_rounded,
                label: l10n.wdCompletedRequests,
                count: data.completedRequests,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s4),
        SizedBox(
          height: 220,
          child: EmptyState(
            icon: Icons.inbox_rounded,
            title: l10n.wdEmptyTitle,
            body: approved ? l10n.wdEmptyBodyApproved : l10n.wdEmptyBody,
          ),
        ),
        if (!approved) ...[
          const SizedBox(height: AppSpacing.s2),
          BusyButton(
            label: l10n.wdViewStatus,
            style: BusyButtonStyle.outlined,
            onPressed: () => context.push(AppRoutes.workerVerification),
          ),
        ],
      ],
    );
  }
}

/// تنبيه «استقبال الطلبات يبدأ بعد توثيق الملف» بلون حالة التوثيق.
class _LimitedBanner extends StatelessWidget {
  const _LimitedBanner({required this.status});

  final VerificationStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final color = verificationColor(context, status);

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
          Icon(verificationIcon(status), color: color.foreground),
          const SizedBox(width: AppSpacing.s1),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  verificationLabel(l10n, status),
                  style: theme.textTheme.titleSmall
                      ?.copyWith(color: color.foreground),
                ),
                const SizedBox(height: AppSpacing.half),
                Text(
                  l10n.wdLimitedBody,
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

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.icon,
    required this.label,
    required this.count,
  });

  final IconData icon;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      label: '$label: $count',
      excludeSemantics: true,
      child: OutlinedCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(height: AppSpacing.s1),
            Text('$count', style: theme.textTheme.headlineMedium),
            Text(
              label,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
