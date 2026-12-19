import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/booking_status_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../domain/booking_models.dart';

/// «تم إرسال طلبك». زرار الرجوع في الجهاز بيودّي للرئيسية (مش لنموذج الحجز).
class BookingSentScreen extends StatelessWidget {
  const BookingSentScreen({super.key, this.photosFailed = 0});

  /// عدد صور المشكلة اللي ما اترفعتش (الطلب نفسه اتسجّل). لو أكتر من صفر بيظهر تنبيه.
  final int photosFailed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final nextSteps = [
      l10n.nbSentStep1,
      l10n.nbSentStep2,
      l10n.nbSentStep3,
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(AppRoutes.home);
      },
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.formPadding),
            children: [
              const SizedBox(height: AppSpacing.s4),
              Center(
                child: Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    size: 48,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s3),
              Text(
                l10n.nbSentTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.s1),
              Text(
                l10n.nbSentBody,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
              const SizedBox(height: AppSpacing.s2),
              Center(
                child: BookingStatusChip(
                  status: BookingStatus.pending,
                  label: bookingStatusLabel(l10n, BookingStatus.pending),
                ),
              ),
              if (photosFailed > 0) ...[
                const SizedBox(height: AppSpacing.s3),
                NoticeBanner(
                  message: l10n.nbSentPhotosFailed,
                  kind: NoticeKind.info,
                ),
              ],
              const SizedBox(height: AppSpacing.s3),
              OutlinedCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.nbSentNext, style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.s1),
                    for (final step in nextSteps)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.half + 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(
                                Icons.check_circle_outline_rounded,
                                size: 18,
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.s1),
                            Expanded(
                              child: Text(
                                step,
                                style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.s3),
              BusyButton(
                label: l10n.nbSentViewBookings,
                onPressed: () => context.go(AppRoutes.bookings),
              ),
              const SizedBox(height: AppSpacing.s1),
              TextButton(
                onPressed: () => context.go(AppRoutes.home),
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                ),
                child: Text(l10n.nbSentBackHome),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
