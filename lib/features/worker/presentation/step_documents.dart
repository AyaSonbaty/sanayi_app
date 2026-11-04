import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../domain/worker_models.dart';
import 'document_upload_tile.dart';
import 'onboarding_scaffold.dart';

/// الخطوة 4: رفع البطاقة الشخصية (وجهين، مطلوبين) وشهادة الخبرة (اختيارية).
/// الوثيقة بتترفع فورًا أول ما تتختار، و«التالي» بيتأكد إن الوجهين موجودين.
class StepDocuments extends ConsumerStatefulWidget {
  const StepDocuments({super.key, required this.profile});

  final WorkerProfile profile;

  @override
  ConsumerState<StepDocuments> createState() => _StepDocumentsState();
}

class _StepDocumentsState extends ConsumerState<StepDocuments> {
  bool _showMissingError = false;

  void _next(List<WorkerDocument> docs) {
    final hasBoth = documentOfType(docs, DocumentType.idFront) != null &&
        documentOfType(docs, DocumentType.idBack) != null;
    if (!hasBoth) {
      setState(() => _showMissingError = true);
      return;
    }
    goToOnboardingStep(context, 5);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    // الحقيقة من الـ provider (بيتحدّث مع كل رفع وحذف).
    final profile = ref.watch(workerProfileProvider).data ?? widget.profile;
    final docs = profile.documents;
    final notifier = ref.read(workerProfileProvider.notifier);

    return OnboardingScaffold(
      step: 4,
      onNext: () => _next(docs),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.onbStep4Title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.onbDocsBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s2),
          NoticeBanner(
            kind: NoticeKind.info,
            icon: Icons.lock_outline_rounded,
            message: l10n.onbDocsPrivacy,
          ),
          const SizedBox(height: AppSpacing.s3),
          if (_showMissingError) ...[
            NoticeBanner(message: l10n.onbDocsRequired),
            const SizedBox(height: AppSpacing.s2),
          ],
          for (final type in documentOrder) ...[
            DocumentUploadTile(
              type: type,
              current: documentOfType(docs, type),
              isRequired: type != DocumentType.proof,
              onUploaded: (doc) {
                notifier.applyDocument(doc);
                setState(() => _showMissingError = false);
              },
              onDeleted: notifier.dropDocument,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
        ],
      ),
    );
  }
}
