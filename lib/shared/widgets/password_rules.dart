import 'package:flutter/material.dart';

import '../../core/l10n_x.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/validation/password_policy.dart';

/// شروط كلمة المرور. كل شرط: أيقونة فاضية قبل التحقق، وعلامة صح بعده، مع النص نفسه.
class PasswordRules extends StatelessWidget {
  const PasswordRules({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Rule(label: l10n.passwordRuleLength, met: PasswordPolicy.hasMinLength(password)),
        _Rule(label: l10n.passwordRuleLetter, met: PasswordPolicy.hasLetter(password)),
        _Rule(label: l10n.passwordRuleDigit, met: PasswordPolicy.hasDigit(password)),
      ],
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.label, required this.met});

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = met ? scheme.primary : scheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.half),
      child: Row(
        children: [
          Icon(
            met
                ? Icons.check_circle_outline_rounded
                : Icons.radio_button_unchecked_rounded,
            size: 20,
            color: color,
          ),
          const SizedBox(width: AppSpacing.s1),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}