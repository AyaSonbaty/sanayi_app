import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/files/file_choice.dart';
import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/document_viewer_screen.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';
import 'document_labels.dart';

/// خانة رفع وثيقة واحدة: فاضية، بترفع (بشريط تقدم وإلغاء)، اترفعت (معاينة واستبدال وحذف)، أو فشلت.
/// بتتكلم مع الـ API بنفسها، والشاشة الأب بتعرف بالنتيجة من [onUploaded] و[onDeleted].
class DocumentUploadTile extends ConsumerStatefulWidget {
  const DocumentUploadTile({
    super.key,
    required this.type,
    required this.current,
    required this.isRequired,
    required this.onUploaded,
    required this.onDeleted,
    this.highlight = false,
    this.readOnly = false,
  });

  final DocumentType type;
  final WorkerDocument? current;
  final bool isRequired;
  final ValueChanged<WorkerDocument> onUploaded;
  final ValueChanged<String> onDeleted;

  /// الأدمن طلب إعادة رفع الوثيقة دي: بنعرض «يلزم إعادة الرفع» وملاحظتها.
  final bool highlight;

  /// وثيقة مقبولة: بنعرضها من غير أزرار تعديل.
  final bool readOnly;

  @override
  ConsumerState<DocumentUploadTile> createState() => _DocumentUploadTileState();
}

class _DocumentUploadTileState extends ConsumerState<DocumentUploadTile> {
  bool _uploading = false;
  bool _deleting = false;
  double _progress = 0;
  String? _error;
  CancelToken? _token;

  WorkerRepository get _repo => ref.read(workerRepositoryProvider);

  Future<void> _pick() async {
    final l10n = context.l10n;
    final picked = await pickFileSafely();
    if (picked == null || !mounted) return;

    if (!isAllowedExtension(picked.name)) {
      setState(() => _error = l10n.wkErrFileType);
      return;
    }
    if (picked.size > maxUploadBytes) {
      setState(() => _error = l10n.wkErrFileTooLarge);
      return;
    }

    final token = CancelToken();
    setState(() {
      _uploading = true;
      _progress = 0;
      _error = null;
      _token = token;
    });

    try {
      final doc = await _repo.uploadDocument(
        type: widget.type,
        name: picked.name,
        bytes: picked.bytes,
        cancelToken: token,
        onProgress: (sent, total) {
          if (total > 0 && mounted) setState(() => _progress = sent / total);
        },
      );
      if (!mounted) return;
      setState(() => _uploading = false);
      widget.onUploaded(doc);
    } on UploadCancelled {
      if (mounted) setState(() => _uploading = false);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _uploading = false;
        _error = workerErrorText(l10n, e);
      });
    }
  }

  void _cancel() => _token?.cancel();

  Future<void> _delete(WorkerDocument doc) async {
    final l10n = context.l10n;
    setState(() {
      _deleting = true;
      _error = null;
    });
    try {
      await _repo.deleteDocument(doc.id);
      if (!mounted) return;
      setState(() => _deleting = false);
      widget.onDeleted(doc.id);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _deleting = false;
        _error = workerErrorText(l10n, e);
      });
    }
  }

  void _preview(WorkerDocument doc) {
    final l10n = context.l10n;
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DocumentViewerScreen(
          items: [
            ViewerItem(
              title: documentTitle(l10n, doc.type),
              format: doc.formatLabel,
              sizeBytes: doc.sizeBytes,
              isImage: doc.isImage,
              load: () => _repo.getDocumentBytes(doc.id),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final doc = widget.current;

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  documentTitle(l10n, widget.type),
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: AppSpacing.s1),
              Text(
                widget.isRequired ? l10n.docRequired : l10n.docOptional,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: widget.isRequired
                      ? scheme.error
                      : scheme.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          if (widget.highlight) ...[
            const SizedBox(height: AppSpacing.s1),
            Row(
              children: [
                Icon(Icons.priority_high_rounded, size: 18, color: scheme.error),
                const SizedBox(width: AppSpacing.half),
                Text(
                  l10n.docReupload,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            if (doc?.note != null && doc!.note!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.half),
                child: Text(doc.note!, style: theme.textTheme.bodyMedium),
              ),
          ],
          const SizedBox(height: AppSpacing.s1),
          if (_uploading)
            _uploadingView(context)
          else if (doc != null)
            _uploadedView(context, doc)
          else
            _emptyView(context),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.s1),
            NoticeBanner(message: _error!),
            if (!_uploading && !widget.readOnly)
              TextButton(
                onPressed: _pick,
                style: TextButton.styleFrom(
                  minimumSize: const Size(
                    AppSpacing.minTouchTarget,
                    AppSpacing.minTouchTarget,
                  ),
                ),
                child: Text(l10n.docPickAnother),
              ),
          ],
        ],
      ),
    );
  }

  Widget _emptyView(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      onTap: widget.readOnly ? null : _pick,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 96),
        padding: const EdgeInsets.all(AppSpacing.s2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: scheme.outline),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.upload_file_rounded, color: scheme.primary, size: 28),
            const SizedBox(height: AppSpacing.half),
            Text(
              l10n.docUpload,
              style: theme.textTheme.titleSmall?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: AppSpacing.half),
            Text(
              l10n.docUploadHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _uploadingView(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final percent = (_progress * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.docUploading(percent), style: theme.textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.s1),
        LinearProgressIndicator(value: _progress),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: _cancel,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
            ),
            child: Text(l10n.docCancel),
          ),
        ),
      ],
    );
  }

  Widget _uploadedView(BuildContext context, WorkerDocument doc) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accepted = doc.status == DocumentStatus.accepted;
    final editable = !widget.readOnly && !accepted;

    final size = '${megabytes(doc.sizeBytes)} ${l10n.docMbUnit}';
    final subtitle = accepted
        ? '$size · ${l10n.docAccepted}'
        : '$size · ${l10n.docUploaded}';

    const compact = Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
                    doc.originalName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: accepted ? scheme.primary : scheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (accepted)
              Icon(Icons.check_circle_rounded, color: scheme.primary),
          ],
        ),
        Wrap(
          spacing: AppSpacing.s1,
          children: [
            TextButton(
              onPressed: () => _preview(doc),
              style: TextButton.styleFrom(minimumSize: compact),
              child: Text(l10n.docPreview),
            ),
            if (editable)
              TextButton(
                onPressed: (_uploading || _deleting) ? null : _pick,
                style: TextButton.styleFrom(minimumSize: compact),
                child: Text(l10n.docReplace),
              ),
            if (editable)
              TextButton(
                onPressed: (_uploading || _deleting) ? null : () => _delete(doc),
                style: TextButton.styleFrom(
                  minimumSize: compact,
                  foregroundColor: scheme.error,
                ),
                child: Text(l10n.docDelete),
              ),
          ],
        ),
      ],
    );
  }
}
