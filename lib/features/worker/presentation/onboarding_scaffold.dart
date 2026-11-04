import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/data/auth_repository.dart';

const onboardingStepCount = 5;

void goToOnboardingStep(BuildContext context, int step) =>
    context.go(AppRoutes.workerOnboardingStep(step));

String onboardingStepTitle(AppLocalizations l10n, int step) => switch (step) {
      1 => l10n.onbStep1Title,
      2 => l10n.onbStep2Title,
      3 => l10n.onbStep3Title,
      4 => l10n.onbStep4Title,
      _ => l10n.onbStep5Title,
    };

/// هيكل خطوات تسجيل الصنايعي: عنوان، مؤشر 5 خطوات، المحتوى، وأزرار «السابق» و«التالي» ثابتة تحت.
class OnboardingScaffold extends ConsumerWidget {
  const OnboardingScaffold({
    super.key,
    required this.step,
    required this.body,
    required this.onNext,
    this.nextLabel,
    this.busyLabel,
    this.isBusy = false,
  });

  final int step;
  final Widget body;
  final VoidCallback? onNext;
  final String? nextLabel;
  final String? busyLabel;
  final bool isBusy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return PopScope(
      // في الخطوة الأولى الرجوع بيطلع من الشاشة. في الباقي بيرجع خطوة.
      canPop: step == 1,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) goToOnboardingStep(context, step - 1);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.onbTitle),
          actions: [
            IconButton(
              tooltip: l10n.logoutButton,
              icon: const Icon(Icons.logout_rounded),
              onPressed: () => ref.read(authRepositoryProvider).logout(),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.formPadding,
                AppSpacing.s1,
                AppSpacing.formPadding,
                AppSpacing.s1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      for (var i = 1; i <= onboardingStepCount; i++)
                        Expanded(
                          child: Container(
                            height: 4,
                            margin: const EdgeInsetsDirectional.only(
                              end: AppSpacing.half,
                            ),
                            decoration: BoxDecoration(
                              color: i <= step
                                  ? scheme.primary
                                  : scheme.outlineVariant,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.full),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s1),
                  Text(
                    l10n.onbStepOf(step, onboardingStepCount,
                        onboardingStepTitle(l10n, step)),
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.formPadding),
                child: body,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(top: BorderSide(color: scheme.outlineVariant)),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    if (step > 1) ...[
                      Expanded(
                        child: BusyButton(
                          label: l10n.onbPrev,
                          style: BusyButtonStyle.outlined,
                          onPressed: isBusy
                              ? null
                              : () => goToOnboardingStep(context, step - 1),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s2),
                    ],
                    Expanded(
                      flex: 2,
                      child: BusyButton(
                        label: nextLabel ?? l10n.onbNext,
                        busyLabel: busyLabel,
                        isBusy: isBusy,
                        onPressed: onNext,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
