import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import 'field_message.dart';

/// مربع الاختيار: منطقة لمس 48 مع التسمية. حالة الخطأ: رسالة نصية بأيقونة تحته (مش اللون وحده).
class TermsCheckbox extends StatelessWidget {
  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.errorText,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => onChanged(!value),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            child: Row(
              children: [
                Checkbox(
                  value: value,
                  isError: hasError,
                  onChanged: (checked) => onChanged(checked ?? false),
                ),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 48),
            child: FieldMessage.error(errorText!),
          ),
      ],
    );
  }
}