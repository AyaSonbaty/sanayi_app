import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'document_labels.dart';
import 'onboarding_scaffold.dart';
import 'step_basic_info.dart';

/// الخطوة 5: مراجعة كل البيانات والتأكيد والإرسال للمراجعة.
class StepReview extends ConsumerStatefulWidget {
  const StepReview({super.key, required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<StepReview> createState() => _StepReviewState();
}

class _StepReviewState extends ConsumerState<StepReview> {
  bool _confirmed = false;
  bool _sending = false;
  ApiException? _error;

  Future<void> _submit() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(workerRepositoryProvider).submit();
      refreshWorkerState(ref);
      if (!mounted) return;
      context.go(AppRoutes.workerVerification);
    } on ApiException catch (e) {
      if (!mounted) return;

      // الحالة اتغيّرت من وراها (اتبعت قبل كده مثلًا): نعيد التحميل ونروح لشاشة الحالة.
      if (e.code == WorkerCodes.profileLocked ||
          e.code == WorkerCodes.verificationInvalidState) {
        refreshWorkerState(ref);
        context.go(AppRoutes.workerVerification);
        return;
      }
      setState(() {
        _sending = false;
        _error = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final profile = ref.watch(workerProfileProvider).data ?? widget.profile;
    final catalog = ref.watch(catalogProvider).data;

    final categoryNames = catalog == null
        ? <String>[]
        : [
            for (final id in profile.categoryIds)
              if (catalog.categoryById(id) != null)
                catalog.categoryById(id)!.name(arabic: arabic),
          ];
    final areaNames = catalog == null
        ? <String>[]
        : [
            for (final id in profile.areaIds)
              if (catalog.areaById(id) != null)
                catalog.areaById(id)!.name(arabic: arabic),
          ];

    final docLines = [
      for (final type in documentOrder)
        if (documentOfType(profile.documents, type) != null)
          documentShortTitle(l10n, type),
    ];

    return OnboardingScaffold(
      step: 5,
      isBusy: _sending,
      nextLabel: l10n.onbSubmit,
      busyLabel: l10n.onbSubmitting,
      onNext: _confirmed ? _submit : null,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.onbStep5Title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.onbReviewBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s3),
          if (_error != null) ...[
            _errorBanner(context, _error!),
            const SizedBox(height: AppSpacing.s2),
          ],
          _ReviewCard(
            title: l10n.onbReviewBasic,
            onEdit: () => goToOnboardingStep(context, 1),
            lines: [
              l10n.onbSummaryName(
                profile.displayName,
                yearsLabel(l10n, profile.yearsExperience),
              ),
              l10n.onbSummaryPrice(profile.priceFrom),
              l10n.onbSummaryPhone(localPhone(profile.phone)),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          _ReviewCard(
            title: l10n.onbStep2Title,
            onEdit: () => goToOnboardingStep(context, 2),
            lines: [categoryNames.isEmpty ? '-' : categoryNames.join('، ')],
          ),
          const SizedBox(height: AppSpacing.s2),
          _ReviewCard(
            title: l10n.onbStep3Title,
            onEdit: () => goToOnboardingStep(context, 3),
            lines: [areaNames.isEmpty ? '-' : areaNames.join('، ')],
          ),
          const SizedBox(height: AppSpacing.s2),
          _ReviewCard(
            title: l10n.onbReviewDocs,
            onEdit: () => goToOnboardingStep(context, 4),
            lines: docLines.isEmpty ? ['-'] : docLines,
          ),
          const SizedBox(height: AppSpacing.s3),
          NoticeBanner(
            kind: NoticeKind.info,
            message: l10n.onbReviewInfo,
          ),
          const SizedBox(height: AppSpacing.s2),
          CheckboxListTile(
            value: _confirmed,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            onChanged: _sending
                ? null
                : (value) => setState(() => _confirmed = value ?? false),
            title: Text(l10n.onbConfirm),
          ),
        ],
      ),
    );
  }

  Widget _errorBanner(BuildContext context, ApiException error) {
    final l10n = context.l10n;
    if (error.isOffline) {
      return NoticeBanner(
        message: l10n.onbSubmitOffline,
        icon: Icons.wifi_off_rounded,
        actionLabel: l10n.wkRetry,
        onAction: _submit,
      );
    }
    return NoticeBanner(
      message: workerErrorText(l10n, error),
      actionLabel: l10n.wkRetry,
      onAction: _submit,
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.title,
    required this.lines,
    required this.onEdit,
  });

  final String title;
  final List<String> lines;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return OutlinedCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.half),
                for (final line in lines)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.half),
                    child: Text(line, style: theme.textTheme.bodyMedium),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: onEdit,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
            ),
            child: Text(l10n.onbEdit),
          ),
        ],
      ),
    );
  }
}
