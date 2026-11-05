import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/paged_list_body.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../application/notification_providers.dart';
import '../domain/notification_models.dart';

IconData _iconOf(String type) => switch (type) {
      'BookingCreated' => Icons.assignment_outlined,
      'BookingAccepted' => Icons.check_circle_outline_rounded,
      'BookingRejected' => Icons.cancel_outlined,
      'BookingCancelled' => Icons.block_rounded,
      'BookingStarted' => Icons.build_outlined,
      'BookingCompleted' => Icons.task_alt_rounded,
      'ReportReceived' => Icons.flag_outlined,
      'ReviewReceived' => Icons.star_outline_rounded,
      'VerificationApproved' ||
      'VerificationNeedsCorrection' ||
      'VerificationRejected' ||
      'NewVerificationSubmission' =>
        Icons.verified_user_outlined,
      _ => Icons.notifications_none_rounded,
    };

/// الإشعارات (العميل والصنايعي): مجمّعة «اليوم / أمس / الأقدم»، والضغط على إشعار بيفتح الحجز.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // رجعنا للتبويب والقايمة محمّلة من زيارة قبل كده: نحدّثها (أول زيارة بتتحمّل لوحدها).
      final state = ref.read(notificationsProvider);
      if (state.loaded && !state.isLoading) {
        ref.read(notificationsProvider.notifier).reload();
      }
    });
  }

  void _open(AppNotification notification) {
    ref.read(notificationsProvider.notifier).markRead(notification.id);

    final isWorker = ref.read(currentUserProvider)?.role == UserRole.worker;
    if (notification.pointsToBooking) {
      final id = notification.refId!;
      context.push(
        isWorker ? AppRoutes.workerRequestDetail(id) : AppRoutes.bookingDetail(id),
      );
    } else if (notification.pointsToVerification && isWorker) {
      context.push(AppRoutes.workerVerification);
    }
  }

  List<Widget> _rows(BuildContext context, List<AppNotification> items) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final rows = <Widget>[];
    DayGroup? lastGroup;

    for (final item in items) {
      final created = item.createdAt;
      final group = created == null ? DayGroup.older : dayGroupOf(created);

      if (group != lastGroup) {
        lastGroup = group;
        rows.add(
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.s1,
              bottom: AppSpacing.s1,
            ),
            child: Text(
              switch (group) {
                DayGroup.today => l10n.ntfGroupToday,
                DayGroup.yesterday => l10n.ntfGroupYesterday,
                DayGroup.older => l10n.ntfGroupOlder,
              },
              style: theme.textTheme.titleSmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        );
      }

      rows.add(
        _NotificationTile(
          notification: item,
          timeText: created == null
              ? ''
              : notificationTime(l10n, created, arabic: arabic),
          onTap: () => _open(item),
        ),
      );
      rows.add(rowGap);
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(notificationsProvider);
    final notifier = ref.read(notificationsProvider.notifier);
    final unread = ref.watch(unreadCountProvider);

    // وصل إشعار جديد وإحنا على الشاشة (العدّاد زاد): نجيبه.
    ref.listen<int>(unreadCountProvider, (previous, next) {
      if (next > (previous ?? 0) && !ref.read(notificationsProvider).isLoading) {
        notifier.reload();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ntfTitle),
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: notifier.markAllRead,
              child: Text(l10n.ntfMarkAllRead),
            ),
        ],
      ),
      body: PagedListBody<AppNotification>(
        state: state,
        onRefresh: notifier.reload,
        onLoadMore: notifier.loadMore,
        rowsBuilder: _rows,
        emptyBuilder: (context) => EmptyState(
          icon: Icons.notifications_none_rounded,
          title: l10n.ntfEmptyTitle,
          body: l10n.ntfEmptyBody,
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.notification,
    required this.timeText,
    required this.onTap,
  });

  final AppNotification notification;
  final String timeText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final unread = !notification.isRead;

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.s2),
          decoration: BoxDecoration(
            color: unread
                ? scheme.primaryContainer.withValues(alpha: 0.45)
                : scheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _iconOf(notification.type),
                  size: 22,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: AppSpacing.s1 + AppSpacing.half),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: unread ? FontWeight.w800 : FontWeight.w600,
                            ),
                          ),
                        ),
                        if (unread)
                          Container(
                            width: 10,
                            height: 10,
                            margin: const EdgeInsetsDirectional.only(start: AppSpacing.s1),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.half),
                    Text(
                      notification.body,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                    if (timeText.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.half + 2),
                      Text(
                        timeText,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
