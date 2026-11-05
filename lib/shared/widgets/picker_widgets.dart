import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// اختيار واحد من قايمة في ورقة سفلية. (بنتجنّب DropdownButtonFormField وRadioListTile
/// لأن واجهتهم بتتغيّر بين نسخ Flutter.)

class SheetOption<T> {
  const SheetOption({required this.value, required this.label, this.icon});

  /// null معناها «الكل» أو «من غير فلتر».
  final T? value;
  final String label;
  final IconData? icon;
}

/// نتيجة الاختيار. موجودة علشان نفرّق بين «اخترت الكل (null)» و«قفلت الورقة من غير اختيار».
class OptionPick<T> {
  const OptionPick(this.value);

  final T? value;
}

Future<OptionPick<T>?> showOptionSheet<T>(
  BuildContext context, {
  required String title,
  required List<SheetOption<T>> options,
  T? selected,
  String? subtitle,
}) {
  return showModalBottomSheet<OptionPick<T>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;

      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.formPadding,
                  0,
                  AppSpacing.formPadding,
                  AppSpacing.s1,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    if (subtitle != null) ...[
                      const SizedBox(height: AppSpacing.half),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final option in options)
                      ListTile(
                        leading: option.icon == null ? null : Icon(option.icon),
                        title: Text(option.label),
                        trailing: option.value == selected
                            ? Icon(Icons.check_rounded, color: scheme.primary)
                            : null,
                        selected: option.value == selected,
                        minVerticalPadding: AppSpacing.s1,
                        onTap: () => Navigator.of(sheetContext)
                            .pop(OptionPick<T>(option.value)),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.s1),
            ],
          ),
        ),
      );
    },
  );
}

/// حقل بيشبه حقل النص لكن بيفتح ورقة اختيار (تخصص، منطقة، تاريخ، وقت).
class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.label,
    required this.onTap,
    this.valueText,
    this.helperText,
    this.errorText,
    this.icon = Icons.expand_more_rounded,
    this.enabled = true,
  });

  final String label;
  final String? valueText;
  final String? helperText;
  final String? errorText;
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final empty = valueText == null || valueText!.isEmpty;

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InputDecorator(
        isEmpty: empty,
        decoration: InputDecoration(
          labelText: label,
          helperText: helperText,
          errorText: errorText,
          enabled: enabled,
          suffixIcon: Icon(icon),
        ),
        child: Text(
          empty ? '' : valueText!,
          style: theme.textTheme.bodyLarge,
        ),
      ),
    );
  }
}
