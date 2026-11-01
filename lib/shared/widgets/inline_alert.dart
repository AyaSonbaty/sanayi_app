import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/theme/status_colors.dart';

enum AlertKind { error, info, success }

/// تنبيه داخل الشاشة: أيقونة + نص عربي معًا. للخطأ العام والنجاح والمعلومات.
/// بانر عدم الاتصال: kind = error + icon = wifi_off + زرار "إعادة المحاولة".
class InlineAlert extends StatelessWidget {
  const InlineAlert({
    super.key,
    required this.kind,
    required this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final AlertKind kind;
  final String message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final success = theme.statusColors.completed;

    final (background, foreground, defaultIcon) = switch (kind) {
      AlertKind.error => (
          scheme.errorContainer,
          scheme.onErrorContainer,
          Icons.error_outline_rounded,
        ),
      AlertKind.info => (
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
          Icons.info_outline_rounded,
        ),
      AlertKind.success => (
          success.background,
          success.foreground,
          Icons.check_circle_outline_rounded,
        ),
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.only(
          start: AppSpacing.s2,
          end: AppSpacing.s1,
          top: 12,
          bottom: 12,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            Icon(icon ?? defaultIcon, color: foreground),
            const SizedBox(width: AppSpacing.s1 + 4),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
              ),
            ),
            if (actionLabel != null)
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(foregroundColor: foreground),
                child: Text(actionLabel!),
              ),
          ],
        ),
      ),
    );
  }
}