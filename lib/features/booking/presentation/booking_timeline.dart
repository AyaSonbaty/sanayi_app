import 'package:flutter/material.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/status_colors.dart';
import '../domain/booking_models.dart';

/// مسار الحجز: خطوة لكل حدث (طلب، قبول، بدء، إتمام...) بالأقدم الأول.
/// العناوين بتختلف بين العميل («طلب الحجز») والصنايعي («تم استلام الطلب»).
class BookingTimeline extends StatelessWidget {
  const BookingTimeline({super.key, required this.events, required this.forWorker});

  final List<BookingEvent> events;
  final bool forWorker;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          forWorker ? l10n.bkTimelineWorker : l10n.bkTimelineCustomer,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s2),
        for (var i = 0; i < events.length; i++)
          _TimelineRow(
            event: events[i],
            isLast: i == events.length - 1,
            forWorker: forWorker,
            arabic: arabic,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.event,
    required this.isLast,
    required this.forWorker,
    required this.arabic,
  });

  final BookingEvent event;
  final bool isLast;
  final bool forWorker;
  final bool arabic;

  StatusColor _color(StatusColors colors) => switch (event.type) {
        BookingEventType.created => colors.pending,
        BookingEventType.accepted => colors.accepted,
        BookingEventType.rejected => colors.rejected,
        BookingEventType.cancelled => colors.cancelled,
        BookingEventType.started => colors.inProgress,
        BookingEventType.completed => colors.completed,
      };

  IconData get _icon => switch (event.type) {
        BookingEventType.created => Icons.assignment_rounded,
        BookingEventType.accepted => Icons.check_circle_rounded,
        BookingEventType.rejected => Icons.cancel_rounded,
        BookingEventType.cancelled => Icons.block_rounded,
        BookingEventType.started => Icons.build_rounded,
        BookingEventType.completed => Icons.task_alt_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = _color(theme.statusColors);

    final title = switch (event.type) {
      BookingEventType.created =>
        forWorker ? l10n.bkEvCreatedWorker : l10n.bkEvCreatedCustomer,
      BookingEventType.accepted =>
        forWorker ? l10n.bkEvAcceptedWorker : l10n.bkEvAcceptedCustomer,
      BookingEventType.rejected =>
        forWorker ? l10n.bkEvRejectedWorker : l10n.bkEvRejectedCustomer,
      BookingEventType.cancelled =>
        forWorker ? l10n.bkEvCancelledWorker : l10n.bkEvCancelledCustomer,
      BookingEventType.started => l10n.bkEvStarted,
      BookingEventType.completed =>
        forWorker ? l10n.bkEvCompletedWorker : l10n.bkEvCompletedCustomer,
    };

    final role = event.byCustomer ? l10n.bkRoleCustomer : l10n.bkRoleWorker;
    final when = formatBookingMoment(event.createdAt, arabic: arabic);
    final note = event.note?.trim() ?? '';

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color.background,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_icon, size: 18, color: color.foreground),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: scheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s1),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.s2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    '$role · ${event.actorName}',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                  Text(
                    when,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                  if (note.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.half + 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s1,
                        vertical: AppSpacing.half + 2,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Text(
                        l10n.bkEvReason(note),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
