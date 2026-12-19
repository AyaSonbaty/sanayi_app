import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/validators.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/auth_page.dart';
import '../../../shared/widgets/inline_alert.dart';
import '../../../shared/widgets/loading_button.dart';
import '../data/auth_repository.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  var _loading = false;

  /// بعد أول ضغطة على الزرار، الأخطاء بتتحدّث فورًا مع الكتابة.
  var _submitted = false;
  var _offline = false;
  String? _generalError;
  Map<String, String> _errors = {};

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Map<String, String> _validate() {
    final l10n = context.l10n;
    final errors = <String, String>{};

    final email = _email.text.trim();
    if (email.isEmpty) {
      errors['email'] = l10n.errEmailRequired;
    } else if (!Validators.isEmail(email)) {
      errors['email'] = l10n.errEmailInvalid;
    }

    if (_password.text.isEmpty) errors['password'] = l10n.errPasswordRequired;

    return errors;
  }

  void _onEdited() {
    if (!_submitted) return;
    setState(() => _errors = _validate());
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
      final session = await ref.read(authRepositoryProvider).login(
            email: _email.text.trim(),
            password: _password.text,
          );
      if (!mounted) return;
      setState(() => _loading = false);
      context.go(AppRoutes.homeFor(session.user.role));
    } on ApiException catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  void _showError(ApiException e) {
    final l10n = context.l10n;

    // الباسورد صح والإيميل لسه ما اتأكدش: السيرفر بعت كود جديد، نفتح شاشة التأكيد.
    if (e.code == ApiCodes.emailNotConfirmed) {
      setState(() => _loading = false);
      context.push(
        Uri(
          path: AppRoutes.verifyEmail,
          queryParameters: {
            'email': _email.text.trim(),
            'retry': '${e.retryAfterSeconds ?? 0}',
          },
        ).toString(),
      );
      return;
    }

    final errors = <String, String>{};
    String? general;
    var offline = false;

    if (e.isOffline) {
      offline = true;
    } else if (e.code == ApiCodes.validationFailed && e.fieldErrors.isNotEmpty) {
      if (e.fieldErrors.containsKey('email')) {
        errors['email'] = l10n.errEmailRequired;
      }
      if (e.fieldErrors.containsKey('password')) {
        errors['password'] = l10n.errPasswordRequired;
      }
      if (errors.isEmpty) general = l10n.errUnexpected;
    } else {
      general = apiErrorText(l10n, e);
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
    final l10n = context.l10n;
    final theme = Theme.of(context);
    const gap = SizedBox(height: AppSpacing.s2);

    return AuthPage(
      title: l10n.loginTitle,
      backFallback: AppRoutes.welcome,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: _loading ? null : () => context.go(AppRoutes.register),
            child: Text(l10n.createNewAccount),
          ),
          // دخول الإدارة: رابط صغير ظاهر (زي أي تطبيق عنده لوحة للموظفين)، مش مخفي.
          TextButton.icon(
            onPressed: _loading ? null : () => context.push(AppRoutes.adminLogin),
            icon: const Icon(Icons.admin_panel_settings_outlined, size: 18),
            label: Text(l10n.loginStaffLink),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurfaceVariant,
              textStyle: theme.textTheme.bodySmall,
            ),
          ),
        ],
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
        Text(l10n.loginHeading, style: theme.textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.s1),
        Text(
          l10n.loginSubtitle,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.s3),
        AppTextField(
          label: l10n.emailLabel,
          hint: l10n.emailHint,
          controller: _email,
          errorText: _errors['email'],
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          ltr: true,
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        gap,
        PasswordField(
          label: l10n.passwordLabel,
          controller: _password,
          errorText: _errors['password'],
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: AppSpacing.s1),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed:
                _loading ? null : () => context.push(AppRoutes.forgotPassword),
            child: Text(l10n.forgotPasswordLink),
          ),
        ),
        const SizedBox(height: AppSpacing.s1),
        LoadingButton(
          label: l10n.loginButton,
          loadingLabel: l10n.signingIn,
          isLoading: _loading,
          onPressed: _submit,
        ),
      ],
    );
  }
}