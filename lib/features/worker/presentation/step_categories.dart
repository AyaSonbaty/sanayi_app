import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/catalog_models.dart';
import '../../catalog/presentation/category_icon.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'onboarding_scaffold.dart';

/// الخطوة 2: اختيار تخصص واحد.
class StepCategories extends ConsumerStatefulWidget {
  const StepCategories({super.key, required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<StepCategories> createState() => _StepCategoriesState();
}

class _StepCategoriesState extends ConsumerState<StepCategories> {
  /// التخصص المختار. لو الصنايعي عنده أكتر من تخصص محفوظ من قبل (بيانات تجريبية قديمة)
  /// بنبدأ بأول واحد، والحفظ بيخلّيه تخصص واحد.
  late String? _selectedId = widget.profile.categoryIds.isEmpty
      ? null
      : widget.profile.categoryIds.first;
  bool _showEmptyError = false;
  bool _saving = false;
  ApiException? _apiError;

  void _select(String id) {
    setState(() {
      _selectedId = id;
      _showEmptyError = false;
    });
  }

  Future<void> _next(Catalog catalog) async {
    // نبعت التصنيف لو لسه فعّال (ممكن يكون اتعطّل بعد ما اتختار).
    final id = _selectedId;
    if (id == null || catalog.categoryById(id) == null) {
      setState(() => _showEmptyError = true);
      return;
    }

    setState(() {
      _saving = true;
      _apiError = null;
    });
    try {
      final saved = await ref.read(workerRepositoryProvider).setCategories([id]);
      ref.read(workerProfileProvider.notifier).setData(saved);
      if (!mounted) return;
      goToOnboardingStep(context, 3);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == WorkerCodes.profileLocked) {
        context.go(AppRoutes.workerVerification);
        return;
      }
      setState(() {
        _saving = false;
        _apiError = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final load = ref.watch(catalogProvider);
    final catalog = load.data;

    final Widget content;
    if (catalog == null) {
      content = SizedBox(
        height: 200,
        child: load.error != null
            ? LoadErrorView(
                error: load.error!,
                onRetry: () => ref.read(catalogProvider.notifier).reload(),
              )
            : const LoadingView(),
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: catalog.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.s1,
              crossAxisSpacing: AppSpacing.s1,
              mainAxisExtent: 64,
            ),
            itemBuilder: (context, index) {
              final category = catalog.categories[index];
              final selected = _selectedId == category.id;
              return _CategoryTile(
                label: category.name(arabic: arabic),
                icon: categoryIcon(category.iconName),
                selected: selected,
                onTap: _saving ? null : () => _select(category.id),
              );
            },
          ),
        ],
      );
    }

    return OnboardingScaffold(
      step: 2,
      isBusy: _saving,
      onNext: catalog == null ? null : () => _next(catalog),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.onbStep2Title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.onbCategoriesBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s3),
          if (_showEmptyError) ...[
            NoticeBanner(message: l10n.onbCategoriesError),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (_apiError != null) ...[
            NoticeBanner(
              message: _apiError!.isOffline
                  ? l10n.wkOffline
                  : workerErrorText(l10n, _apiError!),
              icon: _apiError!.isOffline ? Icons.wifi_off_rounded : null,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          content,
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1 + 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: selected ? scheme.primary : scheme.outlineVariant,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.s1),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                if (selected)
                  Icon(Icons.check_circle_rounded, color: scheme.primary, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
