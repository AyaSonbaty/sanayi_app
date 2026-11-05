import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/booking_status_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../../booking/application/booking_providers.dart';
import '../../booking/domain/booking_models.dart';
import '../../booking/presentation/booking_labels.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/catalog_models.dart';
import '../../catalog/presentation/category_icon.dart';
import '../../discovery/application/discovery_providers.dart';
import '../../discovery/presentation/worker_card.dart';

/// الرئيسية (العميل): ترحيب، بحث، حجزك النشط، التصنيفات، والأعلى تقييمًا.
class CustomerHomeScreen extends ConsumerStatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  ConsumerState<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends ConsumerState<CustomerHomeScreen> {
  @override
  void initState() {
    super.initState();
    // رجعنا للرئيسية: الحجز النشط والأعلى تقييمًا اتحمّلوا قبل كده وممكن يكونوا قدام، فنحدّثهم
    // (البيانات القديمة بتفضل ظاهرة لحد ما الجديدة توصل). أول زيارة بتتحمّل لوحدها.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ref.exists(homeActiveBookingProvider) &&
          ref.read(homeActiveBookingProvider).hasData) {
        ref.read(homeActiveBookingProvider.notifier).reload();
      }
      if (ref.exists(topWorkersProvider) && ref.read(topWorkersProvider).hasData) {
        ref.read(topWorkersProvider.notifier).reload();
      }
    });
  }

  Future<void> _refresh() async {
    await Future.wait([
      ref.read(catalogProvider.notifier).reload(),
      ref.read(topWorkersProvider.notifier).reload(),
      ref.read(homeActiveBookingProvider.notifier).reload(),
    ]);
  }

  String _firstName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isEmpty ? '' : parts.first;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final user = ref.watch(currentUserProvider);
    final catalog = ref.watch(catalogProvider);
    final top = ref.watch(topWorkersProvider);
    final active = ref.watch(homeActiveBookingProvider);

    // أول خطأ بيظهر بشريط واحد فوق (من غير ما نخفي اللي اتحمّل).
    final ApiException? failure = catalog.error ?? top.error ?? active.error;
    final categories = catalog.data?.categories ?? const <CatalogCategory>[];
    final workers = top.data ?? const [];
    final activeBooking =
        (active.data ?? const <BookingSummary>[]).isEmpty ? null : active.data!.first;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.formPadding),
            children: [
              Text(
                l10n.custGreeting(_firstName(user?.fullName ?? '')),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.half),
              Text(
                l10n.custGreetingSub,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.s2),
              _SearchEntry(
                hint: l10n.custSearchHint,
                onTap: () => context.push('${AppRoutes.workers}?focus=1'),
              ),
              if (failure != null) ...[
                const SizedBox(height: AppSpacing.s2),
                NoticeBanner(
                  message: failure.isOffline
                      ? l10n.custHomeOffline
                      : workerErrorText(l10n, failure),
                  kind: failure.isOffline ? NoticeKind.info : NoticeKind.error,
                  icon: failure.isOffline ? Icons.wifi_off_rounded : null,
                  actionLabel: l10n.wkRetry,
                  onAction: _refresh,
                ),
              ],
              if (activeBooking != null) ...[
                const SizedBox(height: AppSpacing.s3),
                _ActiveBookingCard(
                  booking: activeBooking,
                  onTap: () => context.push(AppRoutes.bookingDetail(activeBooking.id)),
                ),
              ],
              const SizedBox(height: AppSpacing.s3),
              _SectionHeader(
                title: l10n.custCategoriesTitle,
                actionLabel: l10n.custShowAll,
                onAction: () => context.push(AppRoutes.workers),
              ),
              const SizedBox(height: AppSpacing.s1),
              if (categories.isEmpty && catalog.isLoading)
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.s3),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 0.8,
                  mainAxisSpacing: AppSpacing.s1,
                  crossAxisSpacing: AppSpacing.s1,
                  children: [
                    for (final category in categories)
                      _CategoryTile(
                        icon: categoryIcon(category.iconName),
                        label: category.name(arabic: arabic),
                        onTap: () => context.push(
                          '${AppRoutes.workers}?categoryId=${category.id}',
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: AppSpacing.s3),
              _SectionHeader(
                title: l10n.custTopRated,
                actionLabel: l10n.custShowAll,
                onAction: () => context.push(AppRoutes.workers),
              ),
              const SizedBox(height: AppSpacing.s1),
              if (workers.isEmpty && top.isLoading)
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.s3),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (workers.isEmpty && top.hasData)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.s2),
                  child: Text(
                    l10n.custEmptyTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                )
              else
                for (final worker in workers) ...[
                  WorkerCard(
                    worker: worker,
                    onTap: () => context.push(AppRoutes.workerProfile(worker.id)),
                  ),
                  const SizedBox(height: AppSpacing.s1 + AppSpacing.half),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

/// حقل بحث شكلًا بس: الضغط عليه بيفتح شاشة البحث والكيبورد جاهز.
class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.hint, required this.onTap});

  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: hint,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: scheme.outline),
          ),
          child: Row(
            children: [
              Icon(Icons.search_rounded, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: Text(
                  hint,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Icon(icon, color: scheme.onPrimaryContainer),
            ),
            const SizedBox(height: AppSpacing.half + 2),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }
}

/// «حجزك النشط»: أقرب حجز قيد الانتظار أو مقبول أو جاري.
class _ActiveBookingCard extends StatelessWidget {
  const _ActiveBookingCard({required this.booking, required this.onTap});

  final BookingSummary booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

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
                children: [
                  Expanded(
                    child: Text(l10n.custActiveBooking, style: theme.textTheme.titleSmall),
                  ),
                  BookingStatusChip(
                    status: booking.status,
                    label: bookingStatusLabel(l10n, booking.status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s1),
              Text(
                '${booking.categoryName(arabic: arabic)} · ${booking.counterpartName}',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.half),
              Text(
                '${bookingDateLabel(l10n, booking.status, detail: false)}: '
                '${formatBookingMoment(booking.displayDate, arabic: arabic)}',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.s1),
              Row(
                children: [
                  Text(
                    l10n.bkViewDetails,
                    style: theme.textTheme.labelLarge?.copyWith(color: scheme.primary),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: scheme.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
