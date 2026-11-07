import 'package:flutter/material.dart';

import '../../core/l10n_x.dart';
import '../../core/theme/app_tokens.dart';

/// اختيار التقييم بالنجوم (1 إلى 5). النجمة الفاضية بحدود، والمختارة مليانة.
/// كل نجمة منطقة لمس 48 × 48، ولها وصف للقارئ الصوتي («3 من 5»).
class RatingInput extends StatelessWidget {
  const RatingInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  /// 0 معناها لسه ما اختارش.
  final int value;
  final ValueChanged<int> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = Theme.of(context).colorScheme.secondary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          Semantics(
            button: true,
            selected: value == i,
            label: l10n.rvOutOf(i),
            excludeSemantics: true,
            child: InkResponse(
              onTap: enabled ? () => onChanged(i) : null,
              radius: AppSpacing.minTouchTarget / 2,
              child: SizedBox(
                width: AppSpacing.minTouchTarget,
                height: AppSpacing.minTouchTarget,
                child: Icon(
                  value >= i ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 36,
                  color: enabled ? color : color.withValues(alpha: 0.5),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
