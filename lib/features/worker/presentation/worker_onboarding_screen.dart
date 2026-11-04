import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../domain/worker_models.dart';
import 'step_areas.dart';
import 'step_basic_info.dart';
import 'step_categories.dart';
import 'step_documents.dart';
import 'step_review.dart';

/// بيحمّل ملف الصنايعي الأول، وبعدين بيعرض الخطوة المطلوبة (من الرابط /worker/onboarding/:step).
/// لو الملف قيد المراجعة أو موثّق ما ينفعش يتعدّل، فبنودّيه لشاشة الحالة.
class WorkerOnboardingScreen extends ConsumerWidget {
  const WorkerOnboardingScreen({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final load = ref.watch(workerProfileProvider);
    final profile = load.data;

    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.onbTitle)),
        body: load.error != null
            ? LoadErrorView(
                error: load.error!,
                onRetry: () =>
                    ref.read(workerProfileProvider.notifier).reload(),
              )
            : const LoadingView(),
      );
    }

    if (profile.status == VerificationStatus.underReview ||
        profile.status == VerificationStatus.approved) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.workerVerification);
      });
      return const Scaffold(body: LoadingView());
    }

    final safeStep = step < 1 ? 1 : (step > 5 ? 5 : step);
    return switch (safeStep) {
      1 => StepBasicInfo(profile: profile),
      2 => StepCategories(profile: profile),
      3 => StepAreas(profile: profile),
      4 => StepDocuments(profile: profile),
      _ => StepReview(profile: profile),
    };
  }
}
