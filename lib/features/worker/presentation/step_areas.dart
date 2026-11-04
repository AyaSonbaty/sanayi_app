import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/catalog_models.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'onboarding_scaffold.dart';

/// «تم اختيار 3 مناطق» بالتصريف العربي.
String areasCounterText(AppLocalizations l10n, int n) {
  if (n <= 0) return l10n.onbAreasNone;
  if (n == 1) return l10n.onbAreasOne;
  if (n == 2) return l10n.onbAreasTwo;
  if (n <= 10) return l10n.onbAreasFew(n);
  return l10n.onbAreasMany(n);
}

/// الخطوة 3: مناطق الخدمة.
class StepAreas extends ConsumerStatefulWidget {
  const StepAreas({super.key, required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<StepAreas> createState() => _StepAreasState();
}

class _StepAreasState extends ConsumerState<StepAreas> {
  late final Set<String> _selected = widget.profile.areaIds.toSet();
  bool _showEmptyError = false;
  bool _saving = false;
  ApiException? _apiError;

  void _toggle(String id, bool value) {
    setState(() {
      if (value) {
        _selected.add(id);
      } else {
        _selected.remove(id);
      }
      _showEmptyError = false;
    });
  }

  Future<void> _next(Catalog catalog) async {
    final ids = _selected.where((id) => catalog.areaById(id) != null).toList();
    if (ids.isEmpty) {
      setState(() => _showEmptyError = true);
      return;
    }

    setState(() {
      _saving = true;
      _apiError = null;
    });
    try {
      final saved = await ref.read(workerRepositoryProvider).setAreas(ids);
      ref.read(workerProfileProvider.notifier).setData(saved);
      if (!mounted) return;
      goToOnboardingStep(context, 4);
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
      final selectedCount =
          _selected.where((id) => catalog.areaById(id) != null).length;
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            areasCounterText(l10n, selectedCount),
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.s2),
          Wrap(
            spacing: AppSpacing.s1,
            runSpacing: AppSpacing.s1,
            children: [
              for (final area in catalog.areas)
                FilterChip(
                  label: Text(area.name(arabic: arabic)),
                  selected: _selected.contains(area.id),
                  onSelected: _saving ? null : (v) => _toggle(area.id, v),
                ),
            ],
          ),
        ],
      );
    }

    return OnboardingScaffold(
      step: 3,
      isBusy: _saving,
      onNext: catalog == null ? null : () => _next(catalog),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.onbStep3Title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.onbAreasBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s3),
          if (_showEmptyError) ...[
            NoticeBanner(message: l10n.onbAreasError),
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
