import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/validation/password_policy.dart';
import '../../../core/validation/western_digits.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/auth_page.dart';
import '../../../shared/widgets/icon_circle.dart';
import '../../../shared/widgets/inline_alert.dart';
import '../../../shared/widgets/loading_button.dart';
import '../../../shared/widgets/password_rules.dart';
import '../data/auth_repository.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  static const _codeLength = 6;

  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  var _loading = false;
  var _submitted = false;
  var _done = false;
  var _offline = false;
  String? _generalError;
  Map<String, String> _errors = {};

  @override
  void initState() {
    super.initState();

    // وصلنا من غير إيميل: نرجع لشاشة نسيت كلمة المرور.
    if (widget.email.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go(AppRoutes.forgotPassword);
      });
    }
  }

  @override
  void dispose() {
    _code.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Map<String, String> _validate() {
    final l10n = context.l10n;
    final errors = <String, String>{};

    if (_code.text.length != _codeLength) errors['code'] = l10n.errCodeInvalid;

    if (!PasswordPolicy.isValid(_password.text)) {
      errors['newPassword'] = l10n.errPasswordWeak;
    }

    if (_confirm.text.isEmpty || _confirm.text != _password.text) {
      errors['confirm'] = l10n.errPasswordMismatch;
    }

    return errors;
  }

  void _onEdited() {
    setState(() {
      if (_submitted) _errors = _validate();
    });
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final errors = _validate();
    setState(() {
      _submitted = true;
      _generalError = null;
      _offline = false;
      _errors = errors;
    });
    if (errors.isNotEmpty) return;

    setState(() => _loading = true);

    try {
      await ref.read(authRepositoryProvider).resetPassword(
            email: widget.email,
            code: _code.text,
            newPassword: _password.text,
          );
      if (!mounted) return;
      setState(() {
        _loading = false;
        _done = true;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  void _showError(ApiException e) {
    final l10n = context.l10n;
    final errors = <String, String>{};
    String? general;
    var offline = false;

    switch (e.code) {
      case ApiCodes.otpInvalid:
        errors['code'] = l10n.errOtpInvalid(e.attemptsLeft ?? 1);
      case ApiCodes.otpExpired:
        errors['code'] = l10n.errOtpExpired;
      case ApiCodes.otpTooManyAttempts:
        errors['code'] = l10n.errOtpTooMany;
      case ApiCodes.validationFailed:
        if (e.fieldErrors.containsKey('code')) {
          errors['code'] = l10n.errCodeInvalid;
        }
        if (e.fieldErrors.containsKey('newPassword')) {
          errors['newPassword'] = l10n.errPasswordWeak;
        }
        if (errors.isEmpty) general = l10n.errUnexpected;
      default:
        if (e.isOffline) {
          offline = true;
        } else {
          general = apiErrorText(l10n, e);
        }
    }

    setState(() {
      _loading = false;
      _errors = errors;
      _generalError = general;
      _offline = offline;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.email.isEmpty) return const Scaffold();

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    const gap = SizedBox(height: AppSpacing.s2);
    final muted =
        theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant);

    // حالة النجاح: تم تغيير كلمة المرور.
    if (_done) {
      final success = theme.statusColors.completed;

      return AuthPage(
        title: l10n.resetTitle,
        backFallback: AppRoutes.login,
        bottom: LoadingButton(
          label: l10n.loginButton,
          onPressed: () => context.go(AppRoutes.login),
        ),
        children: [
          const SizedBox(height: AppSpacing.s6),
          Center(
            child: IconCircle(
              icon: Icons.check_circle_outline_rounded,
              background: success.background,
              foreground: success.foreground,
            ),
          ),
          gap,
          Text(
            l10n.resetSuccessTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.s1),
          Text(
            l10n.resetSuccessBody,
            textAlign: TextAlign.center,
            style: muted,
          ),
        ],
      );
    }

    return AuthPage(
      title: l10n.resetTitle,
      backFallback: AppRoutes.forgotPassword,
      bottom: LoadingButton(
        label: l10n.savePasswordButton,
        loadingLabel: l10n.sending,
        isLoading: _loading,
        onPressed: _submit,
      ),
      children: [
        if (_offline) ...[
          InlineAlert(
            kind: AlertKind.error,
            icon: Icons.wifi_off_rounded,
            message: l10n.errNetwork,
            actionLabel: l10n.retry,
            onAction: _loading ? null : _submit,
          ),
          gap,
        ],
        if (_generalError != null) ...[
          InlineAlert(kind: AlertKind.error, message: _generalError!),
          gap,
        ],
        Text(l10n.resetHeading, style: theme.textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.s1),
        Text(l10n.resetBody, style: muted),
        const SizedBox(height: AppSpacing.s3),
        AppTextField(
          label: l10n.codeLabel,
          hint: l10n.codeHint,
          helper: l10n.codeHelper,
          controller: _code,
          errorText: _errors['code'],
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.oneTimeCode],
          inputFormatters: [
            const WesternDigitsFormatter(),
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(_codeLength),
          ],
          ltr: true,
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        gap,
        PasswordField(
          label: l10n.newPasswordLabel,
          helper: l10n.passwordHelperStrong,
          controller: _password,
          errorText: _errors['newPassword'],
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        const SizedBox(height: AppSpacing.s1),
        PasswordRules(password: _password.text),
        gap,
        PasswordField(
          label: l10n.confirmPasswordLabel,
          helper: l10n.confirmPasswordHelper,
          controller: _confirm,
          errorText: _errors['confirm'],
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newPassword],
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
          onSubmitted: (_) => _submit(),
        ),
      ],
    );
  }
}