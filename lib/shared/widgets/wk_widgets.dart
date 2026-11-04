import 'package:flutter/material.dart';

import '../../core/errors/worker_error_text.dart';
import '../../core/l10n_x.dart';
import '../../core/network/api_exception.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/status_colors.dart';

/// أدوات واجهة صغيرة مشتركة بين شاشات الصنايعي والأدمن.
/// (مكتوبة مستقلة علشان ما نعتمدش على توقيعات ودجتس المرحلة 1 اللي ممكن تتغير.)

enum NoticeKind { error, info, success }

/// شريط تنبيه: خطأ (أحمر) أو معلومة (أزرق) أو نجاح (أخضر)، بأيقونة ونص، وزرار اختياري.
class NoticeBanner extends StatelessWidget {
  const NoticeBanner({
    super.key,
    required this.message,
    this.kind = NoticeKind.error,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final NoticeKind kind;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final status = theme.statusColors;

    final Color background;
    final Color foreground;
    final IconData defaultIcon;
    switch (kind) {
      case NoticeKind.error:
        background = scheme.errorContainer;
        foreground = scheme.onErrorContainer;
        defaultIcon = Icons.error_outline_rounded;
      case NoticeKind.info:
        background = status.inProgress.background;
        foreground = status.inProgress.foreground;
        defaultIcon = Icons.info_outline_rounded;
      case NoticeKind.success:
        background = status.accepted.background;
        foreground = status.accepted.foreground;
        defaultIcon = Icons.check_circle_outline_rounded;
    }

    return Semantics(
      container: true,
      liveRegion: kind == NoticeKind.error,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s2),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon ?? defaultIcon, color: foreground, size: 22),
                const SizedBox(width: AppSpacing.s1),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: foreground, height: 1.5),
                  ),
                ),
              ],
            ),
            if (actionLabel != null && onAction != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: foreground,
                    minimumSize: const Size(
                      AppSpacing.minTouchTarget,
                      AppSpacing.minTouchTarget,
                    ),
                  ),
                  child: Text(actionLabel!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

enum BusyButtonStyle { filled, outlined, destructive }

/// زرار بعرض كامل، بيعرض دايرة تحميل ونص بديل لما [isBusy].
class BusyButton extends StatelessWidget {
  const BusyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busyLabel,
    this.isBusy = false,
    this.style = BusyButtonStyle.filled,
  });

  final String label;
  final String? busyLabel;
  final VoidCallback? onPressed;
  final bool isBusy;
  final BusyButtonStyle style;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final callback = isBusy ? null : onPressed;
    const size = Size.fromHeight(AppSpacing.minTouchTarget);

    final Widget child = isBusy
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.4),
              ),
              const SizedBox(width: AppSpacing.s1),
              Text(busyLabel ?? label),
            ],
          )
        : Text(label);

    switch (style) {
      case BusyButtonStyle.filled:
        return FilledButton(
          onPressed: callback,
          style: FilledButton.styleFrom(minimumSize: size),
          child: child,
        );
      case BusyButtonStyle.outlined:
        return OutlinedButton(
          onPressed: callback,
          style: OutlinedButton.styleFrom(minimumSize: size),
          child: child,
        );
      case BusyButtonStyle.destructive:
        return OutlinedButton(
          onPressed: callback,
          style: OutlinedButton.styleFrom(
            minimumSize: size,
            foregroundColor: scheme.error,
            side: BorderSide(color: scheme.error),
          ),
          child: child,
        );
    }
  }
}

/// حالة فاضية: أيقونة في دايرة وعنوان وشرح وزرار اختياري.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (body != null) ...[
              const SizedBox(height: AppSpacing.s1),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.s3),
              OutlinedButton(
                onPressed: onAction,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(
                    AppSpacing.minTouchTarget,
                    AppSpacing.minTouchTarget,
                  ),
                ),
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// فشل تحميل شاشة: مفيش اتصال (أيقونة wifi) أو خطأ تاني، وزرار «إعادة المحاولة».
class LoadErrorView extends StatelessWidget {
  const LoadErrorView({super.key, required this.error, required this.onRetry});

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: NoticeBanner(
          message: error.isOffline ? l10n.wkOffline : workerErrorText(l10n, error),
          icon: error.isOffline ? Icons.wifi_off_rounded : null,
          actionLabel: l10n.wkRetry,
          onAction: onRetry,
        ),
      ),
    );
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

/// صف "عنوان: قيمة" في كروت التفاصيل.
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: AppSpacing.s1),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

/// كارت بحدود خفيفة بدل ظل (شكل التصميم).
class OutlinedCard extends StatelessWidget {
  const OutlinedCard({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(AppSpacing.s2),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: child,
    );
  }
}

/// حقل نص متعدد الأسطر بعدّاد (النبذة وملاحظات الأدمن).
class CounterTextField extends StatelessWidget {
  const CounterTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.maxLength,
    this.hint,
    this.helper,
    this.errorText,
    this.minLines = 3,
    this.enabled = true,
    this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final int maxLength;
  final String? hint;
  final String? helper;
  final String? errorText;
  final int minLines;
  final bool enabled;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: minLines + 2,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        errorText: errorText,
        alignLabelWithHint: true,
      ),
    );
  }
}
