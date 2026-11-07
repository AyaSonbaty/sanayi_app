import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/password_policy.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../data/account_repository.dart';

/// «تغيير كلمة المرور». السيرفر بيقفل الجلسات التانية، وبيرجّع جلسة جديدة للجهاز ده.
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();

  bool _saving = false;
  Map<String, String> _errors = {};
  ApiException? _apiError;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _onEdited(String field) {
    if (_errors.containsKey(field) || _apiError != null) {
      setState(() {
        _errors = {..._errors}..remove(field);
        _apiError = null;
      });
    }
  }

  Map<String, String> _validate() {
    final l10n = context.l10n;
    final errors = <String, String>{};
    final current = _current.text;
    final next = _next.text;

    if (current.isEmpty) errors['current'] = l10n.acErrCurrentRequired;

    if (next.isEmpty) {
      errors['next'] = l10n.acErrNewRequired;
    } else if (!PasswordPolicy.hasMinLength(next)) {
      errors['next'] = l10n.acErrNewShort;
    } else if (!PasswordPolicy.hasLetter(next) || !PasswordPolicy.hasDigit(next)) {
      errors['next'] = l10n.acErrNewWeak;
    } else if (current.isNotEmpty && next == current) {
      errors['next'] = l10n.acErrNewSame;
    }

    if (_confirm.text != next) errors['confirm'] = l10n.acErrMismatch;
    return errors;
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final errors = _validate();
    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
        _apiError = null;
      });
      return;
    }

    setState(() {
      _saving = true;
      _errors = {};
      _apiError = null;
    });

    try {
      await ref.read(accountRepositoryProvider).changePassword(
            currentPassword: _current.text,
            newPassword: _next.text,
          );
      if (!mounted) return;
      setState(() {
        _saving = false;
        _current.clear();
        _next.clear();
        _confirm.clear();
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.acPasswordChanged)));
    } on ApiException catch (e) {
      if (!mounted) return;

      final fields = <String, String>{};
      final currentCodes = e.fieldErrors['currentPassword'] ?? const <String>[];
      final newCodes = e.fieldErrors['newPassword'] ?? const <String>[];

      if (currentCodes.contains('incorrect')) {
        fields['current'] = l10n.acErrCurrentWrong;
      } else if (currentCodes.isNotEmpty) {
        fields['current'] = l10n.acErrCurrentRequired;
      }
      if (newCodes.contains('same_as_current')) {
        fields['next'] = l10n.acErrNewSame;
      } else if (newCodes.contains('weak')) {
        fields['next'] = l10n.acErrNewWeak;
      } else if (newCodes.isNotEmpty) {
        fields['next'] = l10n.acErrNewRequired;
      }

      setState(() {
        _saving = false;
        _errors = fields;
        _apiError = fields.isEmpty ? e : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final apiError = _apiError;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.accChangePassword)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if (_errors.isNotEmpty) ...[
            NoticeBanner(message: l10n.acFixFields),
            const SizedBox(height: AppSpacing.s2),
          ],
          if (apiError != null) ...[
            NoticeBanner(
              message: apiError.isOffline
                  ? l10n.wkOffline
                  : bookingErrorText(l10n, apiError),
              icon: apiError.isOffline ? Icons.wifi_off_rounded : null,
            ),
            const SizedBox(height: AppSpacing.s2),
          ],
          PasswordField(
            label: l10n.acCurrentPasswordLabel,
            controller: _current,
            errorText: _errors['current'],
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.password],
            enabled: !_saving,
            onChanged: (_) => _onEdited('current'),
          ),
          const SizedBox(height: AppSpacing.s2),
          PasswordField(
            label: l10n.acNewPasswordLabel,
            helper: l10n.acNewPasswordHelper,
            controller: _next,
            errorText: _errors['next'],
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !_saving,
            onChanged: (_) => _onEdited('next'),
          ),
          const SizedBox(height: AppSpacing.s2),
          PasswordField(
            label: l10n.acConfirmPasswordLabel,
            controller: _confirm,
            errorText: _errors['confirm'],
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !_saving,
            onChanged: (_) => _onEdited('confirm'),
            onSubmitted: (_) => _save(),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          BusyButton(
            label: l10n.acChangePasswordButton,
            busyLabel: l10n.acChangingPassword,
            isBusy: _saving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
