import 'package:flutter/material.dart';

import '../../../core/files/file_choice.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';

/// اختيار صور المشكلة في نموذج الحجز: لحد [maxPhotos] صور (JPG أو PNG، لحد 5 ميجا)،
/// بمعاينة وزرار حذف لكل صورة. الصور بتتبعت للسيرفر بعد ما الطلب يتسجّل (الشاشة اللي بتعمل ده).
class BookingPhotoPicker extends StatelessWidget {
  const BookingPhotoPicker({
    super.key,
    required this.photos,
    required this.enabled,
    required this.errorText,
    required this.onAdd,
    required this.onRemove,
  });

  static const maxPhotos = 3;
  static const _size = 96.0;

  final List<PickedFile> photos;
  final bool enabled;
  final String? errorText;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.nbPhotosTitle, style: theme.textTheme.titleSmall),
        const SizedBox(height: AppSpacing.half),
        Text(
          l10n.nbPhotosHelper,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
        ),
        const SizedBox(height: AppSpacing.s1),
        Wrap(
          spacing: AppSpacing.s1,
          runSpacing: AppSpacing.s1,
          children: [
            for (var i = 0; i < photos.length; i++)
              SizedBox(
                width: _size,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: Image.memory(
                        photos[i].bytes,
                        width: _size,
                        height: _size,
                        fit: BoxFit.cover,
                        // معاينة صغيرة: ما نفكّش الصورة كاملة في الذاكرة.
                        cacheWidth: 288,
                        errorBuilder: (context, error, stack) => Container(
                          width: _size,
                          height: _size,
                          alignment: Alignment.center,
                          color: scheme.surfaceContainerHighest,
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: enabled ? () => onRemove(i) : null,
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: Text(l10n.nbPhotosRemove),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(_size, AppSpacing.minTouchTarget),
                        foregroundColor: scheme.error,
                      ),
                    ),
                  ],
                ),
              ),
            if (photos.length < maxPhotos)
              Semantics(
                button: true,
                label: l10n.nbPhotosAdd,
                child: InkWell(
                  onTap: enabled ? onAdd : null,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: Container(
                    width: _size,
                    height: _size,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: scheme.outline),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          color: enabled
                              ? scheme.primary
                              : scheme.onSurface.withValues(alpha: 0.38),
                        ),
                        const SizedBox(height: AppSpacing.half),
                        Text(
                          l10n.nbPhotosAdd,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: enabled
                                ? scheme.primary
                                : scheme.onSurface.withValues(alpha: 0.38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.s1),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline_rounded, size: 18, color: scheme.error),
              const SizedBox(width: AppSpacing.half + 2),
              Expanded(
                child: Text(
                  errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
