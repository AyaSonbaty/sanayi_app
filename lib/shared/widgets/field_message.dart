import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// سطر رسالة تحت الحقل. الخطأ: أيقونة + نص أحمر (مش اللون وحده). المساعدة: نص رمادي.
class FieldMessage extends StatelessWidget {
  const FieldMessage.error(this.text, {super.key}) : isError = true;

  const FieldMessage.helper(this.text, {super.key}) : isError = false;

  final String text;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isError ? scheme.error : scheme.onSurfaceVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isError) ...[
          Icon(Icons.error_outline_rounded, size: 16, color: color),
          const SizedBox(width: AppSpacing.s1),
        ],
        Expanded(
          child: Text(
            text,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}