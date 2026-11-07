import 'package:flutter/material.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';

/// نصوص ورقة اختيار السبب (إلغاء العميل بعد القبول، رفض الصنايعي، إلغاء الصنايعي).
class ReasonSheetConfig {
  const ReasonSheetConfig({
    required this.title,
    required this.body,
    required this.presets,
    required this.otherLabel,
    required this.choiceError,
    required this.otherHint,
    required this.otherError,
    required this.confirmLabel,
  });

  final String title;
  final String body;

  /// الأسباب الجاهزة (من غير «سبب آخر»).
  final List<String> presets;

  /// آخر اختيار: بيفتح حقل كتابة.
  final String otherLabel;

  /// بتظهر لو ضغط التأكيد من غير ما يختار.
  final String choiceError;
  final String otherHint;

  /// بتظهر لو اختار «آخر» وسابها فاضية.
  final String otherError;
  final String confirmLabel;
}

/// ورقة سفلية بأسباب جاهزة. بترجّع نص السبب (الجاهز أو المكتوب) أو null لو رجع.
Future<String?> showReasonSheet(BuildContext context, ReasonSheetConfig config) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ReasonSheet(config: config),
  );
}

class _ReasonSheet extends StatefulWidget {
  const _ReasonSheet({required this.config});

  final ReasonSheetConfig config;

  @override
  State<_ReasonSheet> createState() => _ReasonSheetState();
}

class _ReasonSheetState extends State<_ReasonSheet> {
  static const _otherIndex = -2;
  static const _maxOther = 200;

  final _other = TextEditingController();
  int? _selected;
  bool _submitted = false;

  @override
  void dispose() {
    _other.dispose();
    super.dispose();
  }

  bool get _isOther => _selected == _otherIndex;

  void _confirm() {
    setState(() => _submitted = true);
    final selected = _selected;
    if (selected == null) return;

    if (_isOther) {
      final text = _other.text.trim();
      if (text.isEmpty) return;
      Navigator.of(context).pop(text);
    } else {
      Navigator.of(context).pop(widget.config.presets[selected]);
    }
  }

  Widget _option(int index, String label) {
    final scheme = Theme.of(context).colorScheme;
    final selected = _selected == index;

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: ListTile(
        leading: Icon(
          selected
              ? Icons.radio_button_checked_rounded
              : Icons.radio_button_unchecked_rounded,
          color: selected ? scheme.primary : scheme.onSurfaceVariant,
        ),
        title: Text(label),
        minVerticalPadding: AppSpacing.s1,
        onTap: () => setState(() => _selected = index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final config = widget.config;

    final choiceMissing = _submitted && _selected == null;
    final otherMissing = _submitted && _isOther && _other.text.trim().isEmpty;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.formPadding,
            0,
            AppSpacing.formPadding,
            AppSpacing.formPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(config.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSpacing.half + 2),
              Text(
                config.body,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
              ),
              const SizedBox(height: AppSpacing.s1),
              for (var i = 0; i < config.presets.length; i++)
                _option(i, config.presets[i]),
              _option(_otherIndex, config.otherLabel),
              if (choiceMissing)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.half),
                  child: Text(
                    config.choiceError,
                    style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
                  ),
                ),
              if (_isOther) ...[
                const SizedBox(height: AppSpacing.s1),
                CounterTextField(
                  label: config.otherLabel,
                  hint: config.otherHint,
                  controller: _other,
                  maxLength: _maxOther,
                  minLines: 2,
                  errorText: otherMissing ? config.otherError : null,
                  onChanged: (_) => setState(() {}),
                ),
              ],
              const SizedBox(height: AppSpacing.s2),
              BusyButton(
                label: config.confirmLabel,
                style: BusyButtonStyle.destructive,
                onPressed: _confirm,
              ),
              const SizedBox(height: AppSpacing.s1),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                ),
                child: Text(l10n.bkBack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// نافذة تأكيد (إلغاء الطلب قبل القبول، تأكيد إتمام العمل). بترجّع true لو أكّد.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  bool destructive = false,
  String? cancelLabel,
}) async {
  final l10n = context.l10n;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final scheme = Theme.of(dialogContext).colorScheme;
      return AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(cancelLabel ?? l10n.bkBack),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                  )
                : null,
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );
  return result ?? false;
}
