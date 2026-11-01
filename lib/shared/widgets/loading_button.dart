import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// الزرار الرئيسي بعرض الشاشة. وقت التحميل: نفس اللون، التلامس معطّل، والنص يتغير + سبينر.
/// لو onPressed = null (والتحميل متوقف) بيظهر معطّل بألوان التعطيل من الثيم.
class LoadingButton extends StatelessWidget {
  const LoadingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loadingLabel,
    this.isLoading = false,
  });

  final String label;
  final String? loadingLabel;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: isLoading
            ? FilledButton.styleFrom(
                disabledBackgroundColor: scheme.primary,
                disabledForegroundColor: scheme.onPrimary,
              )
            : null,
        child: isLoading
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(loadingLabel ?? label),
                  const SizedBox(width: AppSpacing.s1),
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.onPrimary,
                    ),
                  ),
                ],
              )
            : Text(label),
      ),
    );
  }
}