import 'package:flutter/material.dart';

import '../../core/l10n_x.dart';
import '../../core/session/auth_models.dart';
import '../../core/theme/app_tokens.dart';

/// اختيار نوع الحساب: قسمين بارتفاع 48، المحدد بعلامة صح ولون ممتاز (مش اللون وحده).
class AccountTypeSelector extends StatelessWidget {
  const AccountTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final UserRole value;
  final ValueChanged<UserRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<UserRole>(
        showSelectedIcon: true,
        segments: [
          ButtonSegment(
            value: UserRole.customer,
            label: Text(l10n.accountTypeCustomer),
            icon: const Icon(Icons.person_outline_rounded),
          ),
          ButtonSegment(
            value: UserRole.worker,
            label: Text(l10n.accountTypeWorker),
            icon: const Icon(Icons.handyman_rounded),
          ),
        ],
        selected: {value},
        onSelectionChanged: (selection) => onChanged(selection.first),
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size.fromHeight(AppSpacing.minTouchTarget),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: scheme.outline)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.secondaryContainer
                : null,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.onSecondaryContainer
                : scheme.onSurface,
          ),
        ),
      ),
    );
  }
}