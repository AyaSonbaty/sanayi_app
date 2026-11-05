import 'package:flutter/material.dart';

import '../../core/l10n_x.dart';

/// نجوم التقييم (1 إلى 5). الرقم المعروض دايمًا بالأرقام الغربية.
class RatingStars extends StatelessWidget {
  const RatingStars({super.key, required this.rating, this.size = 18});

  /// القيمة من 0 لـ 5 (بتتقرّب لأقرب نص نجمة).
  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.secondary;
    final rounded = (rating * 2).round() / 2;

    return Semantics(
      label: rating.toStringAsFixed(1),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 1; i <= 5; i++)
            Icon(
              rounded >= i
                  ? Icons.star_rounded
                  : (rounded >= i - 0.5
                      ? Icons.star_half_rounded
                      : Icons.star_outline_rounded),
              size: size,
              color: color,
            ),
        ],
      ),
    );
  }
}

/// "★ 4.8 (126 تقييم)" أو "لا توجد تقييمات بعد".
class RatingLine extends StatelessWidget {
  const RatingLine({
    super.key,
    required this.average,
    required this.count,
    this.style,
  });

  final double average;
  final int count;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final textStyle = style ?? theme.textTheme.bodyMedium;

    if (count <= 0) {
      return Text(
        l10n.custNoRatingsYet,
        style: textStyle?.copyWith(color: theme.colorScheme.onSurfaceVariant),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 18, color: theme.colorScheme.secondary),
        const SizedBox(width: 2),
        Text(average.toStringAsFixed(1), style: textStyle),
        const SizedBox(width: 4),
        Text(
          l10n.custRatingCount(count),
          style: textStyle?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
