import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/worker_providers.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'document_upload_tile.dart';

/// «تعديل الوثائق»: الصنايعي يعيد رفع الوثائق اللي الأدمن حدّدها بس، وبعدين يعيد الإرسال.
class WorkerResubmitScreen extends ConsumerStatefulWidget {
  const WorkerResubmitScreen({super.key});

  @override
  ConsumerState<WorkerResubmitScreen> createState() =>
      _WorkerResubmitScreenState();
}

class _WorkerResubmitScreenState extends ConsumerState<WorkerResubmitScreen> {
  bool _sending = false;
  ApiException? _error;

  Future<void> _submit() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(workerRepositoryProvider).resubmit();
      refreshWorkerState(ref);
      if (!mounted) return;
      context.go(AppRoutes.workerVerification);
    } on ApiException catch (e) {
      if (!mounted) return;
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
    final load = ref.watch(workerVerificationProvider);
    final data = load.data;
    final notifier = ref.read(workerVerificationProvider.notifier);

    final Widget body;
    if (data == null) {
      body = load.error != null
          ? LoadErrorView(error: load.error!, onRetry: notifier.reload)
          : const LoadingView();
    } else if (data.status != VerificationStatus.needsCorrection) {
      // مفيش تعديل مطلوب دلوقتي.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.workerVerification);
      });
      body = const LoadingView();
    } else {
      final anyAccepted =
          data.documents.any((d) => d.status == DocumentStatus.accepted);

      body = ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if ((data.adminNote ?? '').isNotEmpty) ...[
            OutlinedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.vsAdminNotes, style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.s1),
                  Text(
                    data.adminNote!,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (anyAccepted) ...[
            NoticeBanner(
              kind: NoticeKind.success,
              message: l10n.rsAcceptedInfo,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          for (final type in documentOrder)
            if (documentOfType(data.documents, type) != null ||
                type == DocumentType.proof) ...[
              Builder(
                builder: (context) {
                  final doc = documentOfType(data.documents, type);
                  return DocumentUploadTile(
                    type: type,
                    current: doc,
                    isRequired: type != DocumentType.proof,
                    highlight: doc?.status == DocumentStatus.needsResubmit,
                    readOnly: doc?.status == DocumentStatus.accepted,
                    onUploaded: notifier.applyDocument,
                    onDeleted: notifier.dropDocument,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.s2),
            ],
          if (_error != null) ...[
            NoticeBanner(
              message: _error!.isOffline
                  ? l10n.wkOffline
                  : workerErrorText(l10n, _error!),
              icon: _error!.isOffline ? Icons.wifi_off_rounded : null,
              actionLabel: l10n.wkRetry,
              onAction: _submit,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          BusyButton(
            label: l10n.rsSubmit,
            busyLabel: l10n.onbSubmitting,
            isBusy: _sending,
            onPressed: data.hasFlaggedDocuments ? null : _submit,
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rsTitle)),
      body: body,
    );
  }
}
