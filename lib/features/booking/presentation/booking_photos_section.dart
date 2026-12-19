import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/document_viewer_screen.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../data/booking_repository.dart';
import '../domain/booking_models.dart';

/// صور المشكلة في تفاصيل الحجز (للعميل وللصنايعي): صور مصغّرة، والضغط على صورة بيفتحها كبيرة
/// بتكبير وتصغير وتنقل بين الصور. الصور بتتحمّل بالتوكن، مفيش روابط عامة.
class BookingPhotosBox extends ConsumerWidget {
  const BookingPhotosBox({
    super.key,
    required this.bookingId,
    required this.photos,
  });

  final String bookingId;
  final List<BookingPhoto> photos;

  void _open(BuildContext context, WidgetRef ref, int index) {
    final l10n = context.l10n;
    final repo = ref.read(bookingRepositoryProvider);

    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DocumentViewerScreen(
          initialIndex: index,
          items: [
            for (final photo in photos)
              ViewerItem(
                title: l10n.bkBoxPhotos,
                format: photo.formatLabel,
                sizeBytes: photo.sizeBytes,
                isImage: true,
                load: () => repo.getPhotoBytes(bookingId, photo.id),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.bkBoxPhotos, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.s1),
          Wrap(
            spacing: AppSpacing.s1,
            runSpacing: AppSpacing.s1,
            children: [
              for (var i = 0; i < photos.length; i++)
                _PhotoThumb(
                  key: ValueKey(photos[i].id),
                  bookingId: bookingId,
                  photo: photos[i],
                  onTap: () => _open(context, ref, i),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// صورة مصغّرة واحدة. الطلب بيتبعت مرة واحدة في initState (مش مع كل rebuild)،
/// ولو فشل الضغط على المربع بيعيد المحاولة.
class _PhotoThumb extends ConsumerStatefulWidget {
  const _PhotoThumb({
    super.key,
    required this.bookingId,
    required this.photo,
    required this.onTap,
  });

  final String bookingId;
  final BookingPhoto photo;
  final VoidCallback onTap;

  @override
  ConsumerState<_PhotoThumb> createState() => _PhotoThumbState();
}

class _PhotoThumbState extends ConsumerState<_PhotoThumb> {
  static const _size = 96.0;

  late Future<Uint8List> _bytes;

  @override
  void initState() {
    super.initState();
    _bytes = _fetch();
  }

  Future<Uint8List> _fetch() => ref
      .read(bookingRepositoryProvider)
      .getPhotoBytes(widget.bookingId, widget.photo.id);

  void _retry() => setState(() => _bytes = _fetch());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    Widget placeholder(Widget child) => Container(
          width: _size,
          height: _size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: child,
        );

    return FutureBuilder<Uint8List>(
      future: _bytes,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return placeholder(
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.4),
            ),
          );
        }

        final data = snapshot.data;
        if (snapshot.hasError || data == null) {
          return Semantics(
            button: true,
            label: l10n.bkPhotoLoadFailed,
            child: InkWell(
              onTap: _retry,
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: placeholder(
                Icon(Icons.broken_image_outlined, color: scheme.onSurfaceVariant),
              ),
            ),
          );
        }

        return Semantics(
          button: true,
          label: l10n.bkBoxPhotos,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Image.memory(
                data,
                width: _size,
                height: _size,
                fit: BoxFit.cover,
                // بنصغّر الصورة وقت الفك علشان 3 صور كبيرة ما تاكلش الذاكرة.
                cacheWidth: 288,
                errorBuilder: (context, error, stack) => placeholder(
                  Icon(Icons.broken_image_outlined, color: scheme.onSurfaceVariant),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
