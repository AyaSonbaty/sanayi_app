import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/theme/status_colors.dart';
import '../../features/booking/domain/booking_models.dart';
import '../../l10n/app_localizations.dart';

/// لون وأيقونة ونص كل حالة حجز (الحالة = لون + أيقونة + نص، مش لون لوحده).
StatusColor bookingStatusColor(BuildContext context, BookingStatus status) {
  final colors = Theme.of(context).statusColors;
  return switch (status) {
    BookingStatus.pending => colors.pending,
    BookingStatus.accepted => colors.accepted,
    BookingStatus.inProgress => colors.inProgress,
    BookingStatus.completed => colors.completed,
    BookingStatus.rejected => colors.rejected,
    BookingStatus.cancelled => colors.cancelled,
  };
}

IconData bookingStatusIcon(BookingStatus status) => switch (status) {
      BookingStatus.pending => Icons.schedule_rounded,
      BookingStatus.accepted => Icons.check_circle_rounded,
      BookingStatus.inProgress => Icons.build_rounded,
      BookingStatus.completed => Icons.task_alt_rounded,
      BookingStatus.rejected => Icons.cancel_rounded,
      BookingStatus.cancelled => Icons.block_rounded,
    };

String bookingStatusLabel(AppLocalizations l10n, BookingStatus status) =>
    switch (status) {
      BookingStatus.pending => l10n.bkStatusPending,
      BookingStatus.accepted => l10n.bkStatusAccepted,
      BookingStatus.inProgress => l10n.bkStatusInProgress,
      BookingStatus.completed => l10n.bkStatusCompleted,
      BookingStatus.rejected => l10n.bkStatusRejected,
      BookingStatus.cancelled => l10n.bkStatusCancelled,
    };

class BookingStatusChip extends StatelessWidget {
  const BookingStatusChip({super.key, required this.status, required this.label});

  final BookingStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = bookingStatusColor(context, status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s1 + AppSpacing.half,
        vertical: AppSpacing.half + 2,
      ),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(bookingStatusIcon(status), size: 16, color: color.foreground),
          const SizedBox(width: AppSpacing.half + 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color.foreground,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
