import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../core/format/format_x.dart';
import '../../core/l10n_x.dart';
import '../../core/theme/app_tokens.dart';

/// وثيقة جاهزة للعرض. [load] بتجيب البايتات بالتوكن (مفيش روابط عامة للملفات).
class ViewerItem {
  const ViewerItem({
    required this.title,
    required this.format,
    required this.sizeBytes,
    required this.isImage,
    required this.load,
  });

  final String title;
  final String format;
  final int sizeBytes;
  final bool isImage;
  final Future<Uint8List> Function() load;
}

// ألوان العارض الغامقة من التصميم.
const _viewerBackground = Color(0xFF32311F);
const _viewerSurface = Color(0xFF3F3E2A);
const _viewerText = Color(0xFFF7F1DF);

/// عارض الوثائق: تكبير وتصغير بالأزرار أو بالأصابع، وتنقل بين الوثائق.
/// الصور بس. ملفات PDF بتظهر رسالة إن المعاينة مش متاحة (إضافة لاحقة ممكنة بحزمة PDF).
class DocumentViewerScreen extends StatefulWidget {
  const DocumentViewerScreen({
    super.key,
    required this.items,
    this.initialIndex = 0,
  });

  final List<ViewerItem> items;
  final int initialIndex;

  @override
  State<DocumentViewerScreen> createState() => _DocumentViewerScreenState();
}

class _DocumentViewerScreenState extends State<DocumentViewerScreen> {
  final _controller = TransformationController();
  late int _index = widget.initialIndex;
  Future<Uint8List>? _future;
  Size _viewport = Size.zero;

  ViewerItem get _item => widget.items[_index];

  @override
  void initState() {
    super.initState();
    _open();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _open() {
    _controller.value = Matrix4.identity();
    _future = _item.isImage ? _item.load() : null;
  }

  void _go(int delta) {
    final next = _index + delta;
    if (next < 0 || next >= widget.items.length) return;
    setState(() {
      _index = next;
      _open();
    });
  }

  void _retry() => setState(() => _future = _item.load());

  double get _scale => _controller.value.getMaxScaleOnAxis();

  void _zoom(double factor) {
    final next = _scale * factor;
    if (next < 1 || next > 5) return;

    final center = Offset(_viewport.width / 2, _viewport.height / 2);
    final change = Matrix4.translationValues(center.dx, center.dy, 0)
        .multiplied(Matrix4.diagonal3Values(factor, factor, 1))
        .multiplied(Matrix4.translationValues(-center.dx, -center.dy, 0));
    setState(() => _controller.value = change.multiplied(_controller.value));
  }

  void _fit() => setState(() => _controller.value = Matrix4.identity());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final item = _item;
    final many = widget.items.length > 1;

    final subtitle =
        '${item.format} · ${megabytes(item.sizeBytes)} ${l10n.docMbUnit} · ${_index + 1} / ${widget.items.length}';

    return Scaffold(
      backgroundColor: _viewerBackground,
      appBar: AppBar(
        backgroundColor: _viewerBackground,
        foregroundColor: _viewerText,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(color: _viewerText),
            ),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: _viewerText.withValues(alpha: 0.72),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildViewer(context)),
            Container(
              color: _viewerSurface,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s2,
                vertical: AppSpacing.s1,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.isImage)
                    Text(
                      l10n.docDragHint,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _viewerText.withValues(alpha: 0.72),
                        fontSize: 12,
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (many)
                        TextButton(
                          onPressed: _index > 0 ? () => _go(-1) : null,
                          style: TextButton.styleFrom(
                            foregroundColor: _viewerText,
                            minimumSize: const Size(
                              AppSpacing.minTouchTarget,
                              AppSpacing.minTouchTarget,
                            ),
                          ),
                          child: Text(l10n.onbPrev),
                        ),
                      if (item.isImage) ...[
                        IconButton(
                          tooltip: l10n.docZoomOut,
                          color: _viewerText,
                          onPressed: () => _zoom(0.8),
                          icon: const Icon(Icons.remove_rounded),
                        ),
                        SizedBox(
                          width: 64,
                          child: Text(
                            '${(_scale * 100).round()}%',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleSmall
                                ?.copyWith(color: _viewerText),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.docZoomIn,
                          color: _viewerText,
                          onPressed: () => _zoom(1.25),
                          icon: const Icon(Icons.add_rounded),
                        ),
                        IconButton(
                          tooltip: l10n.docFit,
                          color: _viewerText,
                          onPressed: _fit,
                          icon: const Icon(Icons.fit_screen_rounded),
                        ),
                      ],
                      if (many)
                        TextButton(
                          onPressed: _index < widget.items.length - 1
                              ? () => _go(1)
                              : null,
                          style: TextButton.styleFrom(
                            foregroundColor: _viewerText,
                            minimumSize: const Size(
                              AppSpacing.minTouchTarget,
                              AppSpacing.minTouchTarget,
                            ),
                          ),
                          child: Text(l10n.onbNext),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewer(BuildContext context) {
    final l10n = context.l10n;

    if (!_item.isImage) {
      return _message(
        icon: Icons.picture_as_pdf_rounded,
        title: l10n.docPdfTitle,
        body: l10n.docPdfBody,
      );
    }

    return FutureBuilder<Uint8List>(
      key: ValueKey('${_index}_${_future.hashCode}'),
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
            child: CircularProgressIndicator(color: _viewerText),
          );
        }
        if (snapshot.hasError || snapshot.data == null) {
          return _message(
            icon: Icons.broken_image_outlined,
            title: l10n.docLoadFailedTitle,
            body: l10n.docLoadFailedBody,
            actionLabel: l10n.wkRetry,
            onAction: _retry,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            _viewport = constraints.biggest;
            return InteractiveViewer(
              transformationController: _controller,
              minScale: 1,
              maxScale: 5,
              onInteractionEnd: (_) => setState(() {}),
              child: SizedBox.expand(
                child: Image.memory(
                  snapshot.data!,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stack) => _message(
                    icon: Icons.broken_image_outlined,
                    title: l10n.docLoadFailedTitle,
                    body: l10n.docLoadFailedBody,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _message({
    required IconData icon,
    required String title,
    required String body,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: _viewerText),
            const SizedBox(height: AppSpacing.s2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(color: _viewerText),
            ),
            const SizedBox(height: AppSpacing.s1),
            Text(
              body,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: _viewerText.withValues(alpha: 0.8),
                height: 1.5,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.s3),
              OutlinedButton(
                onPressed: onAction,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _viewerText,
                  side: const BorderSide(color: _viewerText),
                  minimumSize: const Size(
                    AppSpacing.minTouchTarget,
                    AppSpacing.minTouchTarget,
                  ),
                ),
                child: Text(actionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
