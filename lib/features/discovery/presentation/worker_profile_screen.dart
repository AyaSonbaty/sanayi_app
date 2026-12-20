import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/cairo_time.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../data/discovery_repository.dart';
import '../domain/discovery_models.dart';
import 'review_tile.dart';
import 'worker_card.dart';

/// الملف العام للصنايعي (للعميل): تخصصات، مناطق، نبذة، سعر، آخر التقييمات، وزرار «طلب الخدمة».
class WorkerProfileScreen extends ConsumerStatefulWidget {
  const WorkerProfileScreen({super.key, required this.workerId});

  final String workerId;

  @override
  ConsumerState<WorkerProfileScreen> createState() => _WorkerProfileScreenState();
}

class _WorkerProfileScreenState extends ConsumerState<WorkerProfileScreen> {
  WorkerPublicProfile? _profile;
  ApiException? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final profile =
          await ref.read(discoveryRepositoryProvider).getWorker(widget.workerId);
      if (!mounted) return;
      setState(() => _profile = profile);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
    }
  }

  String _years(int years) {
    final l10n = context.l10n;
    if (years <= 0) return l10n.custYearsNone;
    return switch (pluralForm(years)) {
      PluralForm.one => l10n.custYearsOne,
      PluralForm.two => l10n.custYearsTwo,
      PluralForm.few => l10n.custYearsFew(years),
      PluralForm.many => l10n.custYearsMany(years),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = _profile;
    final error = _error;

    final Widget body;
    if (profile != null) {
      body = RefreshIndicator(onRefresh: _load, child: _content(context, profile));
    } else if (error != null) {
      // 404 = الصنايعي مش موثّق أو اتقفل حسابه: رسالة واضحة بدل خطأ عام.
      body = error.statusCode == 404
          ? EmptyState(
              icon: Icons.person_off_outlined,
              title: l10n.beWorkerNotAvailable,
            )
          : LoadErrorView(error: error, onRetry: _load);
    } else {
      body = const LoadingView();
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.custProfileTitle)),
      body: body,
      bottomNavigationBar: profile == null ? null : _cta(context, profile),
    );
  }

  Widget _cta(BuildContext context, WorkerPublicProfile profile) {
    final scheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.formPadding),
          child: BusyButton(
            label: context.l10n.custRequestService,
            onPressed: () => context.push(AppRoutes.bookingNewFor(profile.id)),
          ),
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String title, Widget child) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.s1),
          child,
        ],
      ),
    );
  }

  Widget _content(BuildContext context, WorkerPublicProfile p) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final bio = (p.bio ?? '').trim();
    final hasMoreReviews = p.ratingCount > p.recentReviews.length;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Row(
          children: [
            WorkerAvatar(
              name: p.displayName,
              workerId: p.id,
              hasPhoto: p.hasPhoto,
              radius: 36,
            ),
            const SizedBox(width: AppSpacing.s2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.displayName, style: theme.textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.half),
                  const VerifiedBadge(),
                  const SizedBox(height: AppSpacing.half + 2),
                  RatingLine(average: p.ratingAvg, count: p.ratingCount),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s3),
        OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.custPriceFrom(p.priceFrom), style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.half + 2),
              Text(
                l10n.custPriceNote,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
            ],
          ),
        ),
        _section(
          context,
          l10n.custSectionCategories,
          Wrap(
            spacing: AppSpacing.s1,
            runSpacing: AppSpacing.s1,
            children: [
              for (final c in p.categories)
                Chip(
                  avatar: Icon(categoryIcon(c.iconName), size: 18),
                  label: Text(c.name(arabic: arabic)),
                ),
            ],
          ),
        ),
        _section(
          context,
          l10n.custSectionAreas,
          Wrap(
            spacing: AppSpacing.s1,
            runSpacing: AppSpacing.s1,
            children: [
              for (final a in p.areas) Chip(label: Text(a.name(arabic: arabic))),
            ],
          ),
        ),
        if (bio.isNotEmpty)
          _section(
            context,
            l10n.custSectionBio,
            Text(bio, style: theme.textTheme.bodyMedium?.copyWith(height: 1.6)),
          ),
        const SizedBox(height: AppSpacing.s2),
        InfoRow(label: l10n.custYearsLabel, value: _years(p.yearsExperience)),
        const SizedBox(height: AppSpacing.s1),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lock_outline_rounded, size: 18, color: scheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: Text(
                l10n.custLockNote,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s3),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.custReviewsTitle(p.ratingCount),
                style: theme.textTheme.titleMedium,
              ),
            ),
            if (hasMoreReviews)
              TextButton(
                onPressed: () => context.push(AppRoutes.workerReviews(p.id)),
                child: Text(l10n.custShowAll),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.s1),
        if (p.recentReviews.isEmpty)
          OutlinedCard(
            child: Column(
              children: [
                Text(l10n.custNoReviewsTitle, style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.half + 2),
                Text(
                  l10n.custNoReviewsBody,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          )
        else ...[
          for (final review in p.recentReviews) ...[
            ReviewTile(review: review),
            const SizedBox(height: AppSpacing.s1 + AppSpacing.half),
          ],
          if (hasMoreReviews)
            BusyButton(
              label: l10n.custShowAllReviews,
              style: BusyButtonStyle.outlined,
              onPressed: () => context.push(AppRoutes.workerReviews(p.id)),
            ),
        ],
        const SizedBox(height: AppSpacing.s2),
      ],
    );
  }
}
