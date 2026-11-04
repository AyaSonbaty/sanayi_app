import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/verification_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../domain/worker_models.dart';

void _leave(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(AppRoutes.workerDashboard);
  }
}

/// حالة التوثيق عند الصنايعي: قيد المراجعة، تم التوثيق، يلزم تعديل، مرفوض.
class VerificationStatusScreen extends ConsumerWidget {
  const VerificationStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final load = ref.watch(workerVerificationProvider);
    final data = load.data;

    final Widget body;
    if (data == null) {
      body = load.error != null
          ? LoadErrorView(
              error: load.error!,
              onRetry: () => ref.read(workerVerificationProvider.notifier).reload(),
            )
          : const LoadingView();
    } else if (data.status == VerificationStatus.draft) {
      // لسه ما بعتش الملف: مفيش حالة نعرضها.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.workerOnboardingStep(1));
      });
      body = const LoadingView();
    } else {
      body = RefreshIndicator(
        onRefresh: () => ref.read(workerVerificationProvider.notifier).reload(),
        child: _StatusContent(data: data),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.vsTitle),
        leading: BackButton(onPressed: () => _leave(context)),
      ),
      body: body,
    );
  }
}

class _StatusContent extends StatelessWidget {
  const _StatusContent({required this.data});

  final WorkerVerification data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final status = data.status;
    final color = verificationColor(context, status);

    final title = switch (status) {
      VerificationStatus.underReview => l10n.vsUnderReviewTitle,
      VerificationStatus.approved => l10n.vsApprovedTitle,
      VerificationStatus.needsCorrection => l10n.vsCorrectionTitle,
      _ => l10n.vsRejectedTitle,
    };
    final body = switch (status) {
      VerificationStatus.underReview => l10n.vsUnderReviewBody,
      VerificationStatus.approved => l10n.vsApprovedBody,
      VerificationStatus.needsCorrection => l10n.vsCorrectionBody,
      _ => l10n.vsRejectedBody,
    };

    final hasProof = documentOfType(data.documents, DocumentType.proof) != null;
    final docsSummary = hasProof ? l10n.vsDocsIdsProof : l10n.vsDocsIds;

    final updated = formatDate(data.updatedAt, arabic: arabic);
    final updatedText = status == VerificationStatus.underReview
        ? '$updated · ${l10n.vsReceived}'
        : updated;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: color.background,
              shape: BoxShape.circle,
            ),
            child: Icon(verificationIcon(status), size: 36, color: color.foreground),
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        Center(
          child: VerificationChip(
            status: status,
            label: verificationLabel(l10n, status),
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.s1),
        Text(
          body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: scheme.onSurfaceVariant, height: 1.6),
        ),
        const SizedBox(height: AppSpacing.s3),
        OutlinedCard(
          child: Column(
            children: [
              InfoRow(
                label: l10n.vsSubmittedAt,
                value: formatDate(data.submittedAt, arabic: arabic),
              ),
              InfoRow(label: l10n.vsLastUpdate, value: updatedText),
              InfoRow(label: l10n.vsDocuments, value: docsSummary),
            ],
          ),
        ),
        if (status == VerificationStatus.needsCorrection &&
            (data.adminNote ?? '').isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          _NoteCard(title: l10n.vsAdminNotes, text: data.adminNote!),
        ],
        if (status == VerificationStatus.rejected &&
            (data.rejectionReason ?? '').isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          _NoteCard(title: l10n.vsRejectionReason, text: data.rejectionReason!),
        ],
        const SizedBox(height: AppSpacing.s3),
        _action(context, status),
      ],
    );
  }

  Widget _action(BuildContext context, VerificationStatus status) {
    final l10n = context.l10n;
    switch (status) {
      case VerificationStatus.needsCorrection:
        return BusyButton(
          label: l10n.vsEditDocs,
          onPressed: () => context.push(AppRoutes.workerResubmit),
        );
      case VerificationStatus.rejected:
        return BusyButton(
          label: l10n.vsNewRequest,
          onPressed: () => context.go(AppRoutes.workerOnboardingStep(1)),
        );
      case VerificationStatus.approved:
        return BusyButton(
          label: l10n.vsGoToDashboard,
          onPressed: () => context.go(AppRoutes.workerDashboard),
        );
      case VerificationStatus.underReview:
      case VerificationStatus.draft:
        return BusyButton(
          label: l10n.vsBackToDashboard,
          style: BusyButtonStyle.outlined,
          onPressed: () => context.go(AppRoutes.workerDashboard),
        );
    }
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.s1),
          Text(text, style: theme.textTheme.bodyMedium?.copyWith(height: 1.6)),
        ],
      ),
    );
  }
}
