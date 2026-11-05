import 'package:flutter/material.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/booking_status_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../domain/booking_models.dart';
import 'booking_labels.dart';

/// كارت حجز في القوايم: للعميل (حجوزاتي) وللصنايعي (الطلبات).
class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.booking,
    required this.forWorker,
    required this.onTap,
  });

  final BookingSummary booking;
  final bool forWorker;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final area = booking.areaName(arabic: arabic);
    final areaLine = booking.status == BookingStatus.pending
        ? (forWorker
            ? l10n.bkAreaPendingWorker(area)
            : l10n.bkAreaPendingCustomer(area))
        : l10n.bkAreaDetails(area);

    final subtle = theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant);

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(
                      categoryIcon(booking.categoryIcon),
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s1 + AppSpacing.half),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.categoryName(arabic: arabic),
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          booking.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: subtle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s1),
                  BookingStatusChip(
                    status: booking.status,
                    label: bookingStatusLabel(l10n, booking.status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s1 + AppSpacing.half),
              _line(context, Icons.person_outline_rounded, booking.counterpartName),
              _line(
                context,
                Icons.event_outlined,
                '${bookingDateLabel(l10n, booking.status, detail: false)}: '
                '${formatBookingMoment(booking.displayDate, arabic: arabic)}',
              ),
              _line(context, Icons.place_outlined, areaLine),
              const SizedBox(height: AppSpacing.s1),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.custPriceFrom(booking.priceFrom),
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                  Text(
                    l10n.bkViewDetails,
                    style: theme.textTheme.labelLarge?.copyWith(color: scheme.primary),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: scheme.primary,
                    textDirection: Directionality.of(context),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(BuildContext context, IconData icon, String text) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.half + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: AppSpacing.s1),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
