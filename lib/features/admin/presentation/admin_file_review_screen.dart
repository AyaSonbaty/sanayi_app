import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/document_viewer_screen.dart';
import '../../../shared/widgets/verification_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../worker/domain/worker_models.dart';
import '../../worker/presentation/document_labels.dart';
import '../../worker/presentation/step_basic_info.dart' show yearsLabel;
import '../application/admin_providers.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'review_sheets.dart';

/// مراجعة ملف صنايعي: بياناته ووثائقه (عارض الوثيقة) وإجراءات التوثيق والتعديل والرفض.
/// الإجراءات متاحة بس لما الملف «قيد المراجعة». غير كده الشاشة للعرض فقط.
class AdminFileReviewScreen extends ConsumerStatefulWidget {
  const AdminFileReviewScreen({super.key, required this.workerId});

  final String workerId;

  @override
  ConsumerState<AdminFileReviewScreen> createState() =>
      _AdminFileReviewScreenState();
}

class _AdminFileReviewScreenState extends ConsumerState<AdminFileReviewScreen> {
  AdminWorkerFile? _file;
  ApiException? _loadError;
  Uint8List? _photo;

  bool _busy = false;
  String? _actionError;
  bool _actionOffline = false;
  Future<void> Function()? _retry;

  AdminRepository get _repo => ref.read(adminRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _load();
  }

    Future<void> _load() async {
    setState(() => _loadError = null);
    try {
      final file = await _repo.getFile(widget.workerId);
      if (!mounted) return;
      setState(() => _file = file);
      if (file.hasPhoto) _loadPhoto();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _loadError = e);
    }
  }

  void _leave() {
    if (context.canPop()) {
      context.pop(true);
    } else {
      context.go(AppRoutes.adminVerification);
    }
  }

  /// بينفّذ إجراء، ولو نجح بيرجع للطابور برسالة. لو فشل بيعرض شريط الخطأ مع إعادة المحاولة.
  Future<void> _perform(Future<void> Function() action) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);

    setState(() {
      _busy = true;
      _actionError = null;
      _retry = () => _perform(action);
    });

    try {
      await action();
      if (!mounted) return;
      ref.read(adminDashboardProvider.notifier).reload();
      messenger.showSnackBar(SnackBar(content: Text(l10n.adActionDone)));
      _leave();
    } on ApiException catch (e) {
      if (!mounted) return;
      final stale = e.code == WorkerCodes.verificationInvalidState;
      setState(() {
        _busy = false;
        _actionOffline = e.isOffline;
        _actionError = e.isOffline
            ? l10n.adActionFailed
            : stale
                ? l10n.adAlreadyDecided
                : workerErrorText(l10n, e);
      });
      // الملف اتقرّر فيه من حد تاني: نحدّث الشاشة علشان تتحول لوضع العرض.
      if (stale) _load();
    }
  }

  Future<void> _approve(AdminWorkerFile file) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.adApproveTitle),
        content: Text(l10n.adApproveBody(file.displayName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.adCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.adApprove),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _perform(() => _repo.approve(widget.workerId));
  }

  Future<void> _requestCorrection(AdminWorkerFile file) async {
    final result = await showModalBottomSheet<CorrectionResult>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => CorrectionSheet(documents: file.documents),
    );
    if (result == null || !mounted) return;
    await _perform(
      () => _repo.requestCorrection(
        widget.workerId,
        note: result.note,
        documentIds: result.documentIds,
      ),
    );
  }

  Future<void> _reject() async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const RejectSheet(),
    );
    if (reason == null || !mounted) return;
    await _perform(() => _repo.reject(widget.workerId, reason: reason));
  }

  void _openDocument(AdminWorkerFile file, int index) {
    final l10n = context.l10n;
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DocumentViewerScreen(
          initialIndex: index,
          items: [
            for (final doc in file.documents)
              ViewerItem(
                title: documentTitle(l10n, doc.type),
                format: doc.formatLabel,
                sizeBytes: doc.sizeBytes,
                isImage: doc.isImage,
                load: () => _repo.getDocumentBytes(widget.workerId, doc.id),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final file = _file;

    final Widget body;
    if (file == null) {
      body = _loadError != null
          ? LoadErrorView(error: _loadError!, onRetry: _load)
          : const LoadingView();
    } else {
      body = _buildFile(context, file);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adReviewTitle)),
      body: body,
    );
  }

  /// الصورة الشخصية اختيارية: لو فشل تحميلها بنفضل على الحرف الأول.
  Future<void> _loadPhoto() async {
    try {
      final bytes = await _repo.getPhotoBytes(widget.workerId);
      if (mounted) setState(() => _photo = bytes);
    } on ApiException {
      // نتجاهل الخطأ.
    }
  }

  Widget _buildFile(BuildContext context, AdminWorkerFile file) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final reviewable = file.status == VerificationStatus.underReview;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: scheme.primaryContainer,
              backgroundImage: _photo == null ? null : MemoryImage(_photo!),
              child: _photo == null
                  ? Text(
                      initialOf(file.displayName),
                      style: theme.textTheme.titleLarge
                          ?.copyWith(color: scheme.onPrimaryContainer),
                    )
                  : null,
            ),
            const SizedBox(width: AppSpacing.s2),
            Expanded(
              child: Text(file.displayName, style: theme.textTheme.titleMedium),
            ),
            const SizedBox(width: AppSpacing.s1),
            VerificationChip(
              status: file.status,
              label: verificationLabel(l10n, file.status),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s3),
        OutlinedCard(
          child: Column(
            children: [
              InfoRow(
                label: l10n.onbStep2Title,
                value: file.categories.map((c) => c.of(arabic: arabic)).join('، '),
              ),
              InfoRow(
                label: l10n.onbStep3Title,
                value: file.areas.map((a) => a.of(arabic: arabic)).join('، '),
              ),
              InfoRow(
                label: l10n.onbYearsLabel,
                value: yearsLabel(l10n, file.yearsExperience),
              ),
              InfoRow(
                label: l10n.vsSubmittedAt,
                value: formatDate(file.submittedAt, arabic: arabic),
              ),
              if ((file.bio ?? '').isNotEmpty)
                InfoRow(label: l10n.adBio, value: file.bio!),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        Row(
          children: [
            Expanded(
              child: Text(l10n.vsDocuments, style: theme.textTheme.titleMedium),
            ),
            Text(
              l10n.adDocsCount(file.documents.length),
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s1),
        for (var i = 0; i < file.documents.length; i++) ...[
          _DocumentRow(
            doc: file.documents[i],
            onView: () => _openDocument(file, i),
          ),
          const SizedBox(height: AppSpacing.s1),
        ],
        const SizedBox(height: AppSpacing.s2),
        if (_actionError != null) ...[
          NoticeBanner(
            message: _actionError!,
            icon: _actionOffline ? Icons.wifi_off_rounded : null,
            actionLabel: _retry == null ? null : l10n.wkRetry,
            onAction: _retry == null ? null : () => _retry!(),
          ),
          const SizedBox(height: AppSpacing.s2),
        ],
        if (reviewable) ...[
          BusyButton(
            label: l10n.adApproveAction,
            isBusy: _busy,
            onPressed: () => _approve(file),
          ),
          const SizedBox(height: AppSpacing.s1),
          BusyButton(
            label: l10n.adCorrectionAction,
            style: BusyButtonStyle.outlined,
            onPressed: _busy ? null : () => _requestCorrection(file),
          ),
          const SizedBox(height: AppSpacing.s1),
          BusyButton(
            label: l10n.adRejectAction,
            style: BusyButtonStyle.destructive,
            onPressed: _busy ? null : _reject,
          ),
        ] else ...[
          _viewOnly(context, file, arabic),
          const SizedBox(height: AppSpacing.s2),
          BusyButton(
            label: l10n.adBackToQueue,
            style: BusyButtonStyle.outlined,
            onPressed: _leave,
          ),
        ],
      ],
    );
  }

  Widget _viewOnly(BuildContext context, AdminWorkerFile file, bool arabic) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    final text = file.status == VerificationStatus.approved
        ? l10n.adApprovedViewOnly(formatDate(file.reviewedAt, arabic: arabic))
        : l10n.adReviewedViewOnly;

    final note = file.status == VerificationStatus.needsCorrection
        ? file.adminNote
        : file.status == VerificationStatus.rejected
            ? file.rejectionReason
            : null;

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: theme.textTheme.bodyMedium?.copyWith(height: 1.6)),
          if ((note ?? '').isNotEmpty) ...[
            const SizedBox(height: AppSpacing.s1),
            Text(
              file.status == VerificationStatus.rejected
                  ? l10n.vsRejectionReason
                  : l10n.vsAdminNotes,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: AppSpacing.half),
            Text(note!, style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _DocumentRow extends StatelessWidget {
  const _DocumentRow({required this.doc, required this.onView});

  final WorkerDocument doc;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final statusText = switch (doc.status) {
      DocumentStatus.pending => l10n.adDocPending,
      DocumentStatus.accepted => l10n.docAccepted,
      DocumentStatus.needsResubmit => l10n.docReupload,
    };

    return OutlinedCard(
      child: Row(
        children: [
          Icon(
            doc.isImage ? Icons.image_rounded : Icons.picture_as_pdf_rounded,
            color: scheme.onSurfaceVariant,
          ),
          const SizedBox(width: AppSpacing.s1),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  documentShortTitle(l10n, doc.type),
                  style: theme.textTheme.titleSmall,
                ),
                Text(
                  '${doc.formatLabel} · ${megabytes(doc.sizeBytes)} ${l10n.docMbUnit} · $statusText',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onView,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
            ),
            child: Text(l10n.adViewDoc),
          ),
        ],
      ),
    );
  }
}
