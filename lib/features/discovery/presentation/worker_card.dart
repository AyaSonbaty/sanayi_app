import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/status_colors.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/discovery_providers.dart';
import '../domain/discovery_models.dart';

/// صورة الصنايعي لو رفع صورة، وإلا دايرة بالحرف الأول من اسمه.
/// [workerId] و[hasPhoto] من نتيجة البحث أو الملف العام. الصورة بتتحمّل بالتوكن وبتتخزّن في الذاكرة.
class WorkerAvatar extends ConsumerWidget {
  const WorkerAvatar({
    super.key,
    required this.name,
    this.workerId,
    this.hasPhoto = false,
    this.radius = 26,
  });

  final String name;
  final String? workerId;
  final bool hasPhoto;
  final double radius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primaryContainer,
      child: Text(
        initialOf(name),
        style: (radius > 30 ? theme.textTheme.headlineSmall : theme.textTheme.titleMedium)
            ?.copyWith(color: scheme.onPrimaryContainer),
      ),
    );

    final id = workerId;
    if (!hasPhoto || id == null) return fallback;

    final bytes = ref.watch(workerPhotoProvider(id)).value;
    if (bytes == null) return fallback;

    final size = radius * 2;
    return ClipOval(
      child: Image.memory(
        bytes,
        width: size,
        height: size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

/// علامة «صنايعي موثّق». السيرفر بيعرض الموثّقين بس، فالعلامة دايمًا ظاهرة.
class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = Theme.of(context).statusColors.accepted;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.verified_rounded, size: 16, color: color.foreground),
        const SizedBox(width: AppSpacing.half),
        Text(
          l10n.custVerifiedWorker,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: color.foreground, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

/// كارت صنايعي في نتايج البحث والرئيسية.
class WorkerCard extends StatelessWidget {
  const WorkerCard({super.key, required this.worker, required this.onTap});

  final WorkerSummary worker;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final firstCategory = worker.categories.isEmpty ? null : worker.categories.first;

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
                  WorkerAvatar(
                    name: worker.displayName,
                    workerId: worker.id,
                    hasPhoto: worker.hasPhoto,
                  ),
                  const SizedBox(width: AppSpacing.s1 + AppSpacing.half),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(worker.displayName, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 2),
                        const VerifiedBadge(),
                        if (firstCategory != null) ...[
                          const SizedBox(height: AppSpacing.half + 2),
                          Row(
                            children: [
                              Icon(
                                categoryIcon(firstCategory.iconName),
                                size: 18,
                                color: scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: AppSpacing.half + 2),
                              Expanded(
                                child: Text(
                                  worker.categoriesLabel(arabic: arabic),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(color: scheme.onSurfaceVariant),
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: AppSpacing.half + 2),
                        RatingLine(
                          average: worker.ratingAvg,
                          count: worker.ratingCount,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s1 + AppSpacing.half),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.custPriceFrom(worker.priceFrom),
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                  Text(
                    l10n.custViewProfile,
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
}
