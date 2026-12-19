import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/admin_providers.dart';
import '../domain/admin_models.dart';
import 'admin_queue_tile.dart';

/// لوحة الإدارة: أربع أعداد، أقدم ملفات بانتظار المراجعة، وروابط سريعة.
class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final load = ref.watch(adminDashboardProvider);
    final data = load.data;

    final Widget body;
    if (data == null) {
      body = load.error != null
          ? LoadErrorView(
              error: load.error!,
              onRetry: () => ref.read(adminDashboardProvider.notifier).reload(),
            )
          : const LoadingView();
    } else {
      body = RefreshIndicator(
        onRefresh: () => ref.read(adminDashboardProvider.notifier).reload(),
        child: _Content(data: data),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adDashboardTitle)),
      body: body,
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.data});

  final AdminDashboard data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Future<void> openFile(AdminQueueItem item) async {
      await context.push<bool>(AppRoutes.adminVerificationOf(item.workerId));
      ref.read(adminDashboardProvider.notifier).reload();
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.pending_actions_rounded,
                label: l10n.adStatPending,
                value: data.pendingCount,
              ),
            ),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: _StatCard(
                icon: Icons.verified_rounded,
                label: l10n.adStatApproved,
                value: data.approvedWorkers,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s1),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.category_rounded,
                label: l10n.adStatCategories,
                value: data.activeCategories,
              ),
            ),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: _StatCard(
                icon: Icons.event_available_rounded,
                label: l10n.adStatBookings,
                value: data.bookingsThisMonth,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s3),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.adAwaitingReview,
                style: theme.textTheme.titleMedium,
              ),
            ),
            TextButton(
              onPressed: () => context.go(AppRoutes.adminVerification),
              style: TextButton.styleFrom(
                minimumSize: const Size(
                  AppSpacing.minTouchTarget,
                  AppSpacing.minTouchTarget,
                ),
              ),
              child: Text(l10n.adViewAll),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s1),
        if (data.pending.isEmpty)
          SizedBox(
            height: 240,
            child: EmptyState(
              icon: Icons.fact_check_outlined,
              title: l10n.adEmptyTitle,
              body: l10n.adEmptyBody,
              actionLabel: l10n.adRefreshList,
              onAction: () => ref.read(adminDashboardProvider.notifier).reload(),
            ),
          )
        else
          for (final item in data.pending) ...[
            AdminQueueTile(item: item, onTap: () => openFile(item)),
            const SizedBox(height: AppSpacing.s1),
          ],
        const SizedBox(height: AppSpacing.s2),
        InkWell(
          onTap: () => context.go(AppRoutes.adminCategories),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: OutlinedCard(
            child: Row(
              children: [
                Icon(Icons.category_outlined, color: scheme.primary),
                const SizedBox(width: AppSpacing.s1),
                Expanded(
                  child: Text(
                    l10n.adManageCategories(data.activeCategories),
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s1),
        InkWell(
          onTap: () => context.push(AppRoutes.adminReports),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: OutlinedCard(
            child: Row(
              children: [
                Icon(Icons.flag_outlined, color: scheme.primary),
                const SizedBox(width: AppSpacing.s1),
                Expanded(
                  child: Text(
                    l10n.adReportsRow,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: OutlinedCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(height: AppSpacing.s1),
            Text('$value', style: theme.textTheme.headlineMedium),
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
