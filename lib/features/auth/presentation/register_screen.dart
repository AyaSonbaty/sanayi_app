import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/validation/password_policy.dart';
import '../../../core/validation/validators.dart';
import '../../../core/validation/western_digits.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/account_type_selector.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/auth_page.dart';
import '../../../shared/widgets/inline_alert.dart';
import '../../../shared/widgets/loading_button.dart';
import '../../../shared/widgets/password_rules.dart';
import '../../../shared/widgets/terms_checkbox.dart';
import '../data/auth_repository.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  /// الحقول اللي ليها خانة على الشاشة. أي خطأ في حقل تاني بيتعرض كرسالة عامة.
  static const _visibleFields = {
    'fullName',
    'email',
    'phone',
    'password',
    'terms',
  };

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  var _role = UserRole.customer;
  var _terms = false;
  var _loading = false;

  /// بعد أول ضغطة على الزرار، الأخطاء بتتحدّث فورًا مع الكتابة.
  var _submitted = false;
  var _offline = false;
  String? _generalError;
  Map<String, String> _errors = {};

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Map<String, String> _validate() {
    final l10n = context.l10n;
    final errors = <String, String>{};

    final name = _name.text.trim();
    if (name.isEmpty) {
      errors['fullName'] = l10n.errNameRequired;
    } else if (name.length > 100) {
      errors['fullName'] = l10n.errNameTooLong;
    }

    final email = _email.text.trim();
    if (email.isEmpty) {
      errors['email'] = l10n.errEmailRequired;
    } else if (!Validators.isEmail(email)) {
      errors['email'] = l10n.errEmailInvalid;
    }

    if (!Validators.isEgyptianMobile(_phone.text)) {
      errors['phone'] = l10n.errPhoneInvalid;
    }

    if (!PasswordPolicy.isValid(_password.text)) {
      errors['password'] = l10n.errPasswordWeak;
    }

    if (!_terms) errors['terms'] = l10n.errTermsRequired;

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
      final sent = await ref.read(authRepositoryProvider).register(
            fullName: _name.text.trim(),
            email: _email.text.trim(),
            phone: toWesternDigits(_phone.text.trim()),
            password: _password.text,
            role: _role,
            acceptedTerms: _terms,
          );
      if (!mounted) return;
      setState(() => _loading = false);

      context.push(
        Uri(
          path: AppRoutes.verifyEmail,
          queryParameters: {
            'email': sent.email,
            'retry': '${sent.retryAfterSeconds}',
          },
        ).toString(),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      _showApiError(e);
    }
  }

  void _showApiError(ApiException e) {
    final l10n = context.l10n;
    final errors = <String, String>{};
    String? general;
    var offline = false;

    if (e.isOffline) {
      offline = true;
    } else if (e.code == ApiCodes.emailTaken) {
      errors['email'] = l10n.errEmailTaken;
    } else if (e.code == ApiCodes.validationFailed && e.fieldErrors.isNotEmpty) {
      e.fieldErrors.forEach((field, codes) {
        errors[field] =
            _fieldMessage(l10n, field, codes.isEmpty ? '' : codes.first);
      });
      // خطأ في حقل مالوش خانة على الشاشة (زي نوع الحساب): رسالة عامة بدل ما نسكت.
      if (!errors.keys.every(_visibleFields.contains)) {
        errors.removeWhere((field, _) => !_visibleFields.contains(field));
        general = l10n.errUnexpected;
      }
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

  static String _fieldMessage(AppLocalizations l10n, String field, String code) =>
      switch (field) {
        'fullName' =>
          code == 'too_long' ? l10n.errNameTooLong : l10n.errNameRequired,
        'email' =>
          code == 'required' ? l10n.errEmailRequired : l10n.errEmailInvalid,
        'phone' => l10n.errPhoneInvalid,
        'password' => l10n.errPasswordWeak,
        'terms' => l10n.errTermsRequired,
        _ => l10n.errUnexpected,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    const gap = SizedBox(height: AppSpacing.s2);

    return AuthPage(
      title: l10n.createAccount,
      backFallback: AppRoutes.welcome,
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
        Text(
          l10n.accountTypeLabel,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.s1),
        AccountTypeSelector(
          value: _role,
          onChanged: (role) => setState(() => _role = role),
        ),
        gap,
        AppTextField(
          label: l10n.fullNameLabel,
          hint: l10n.fullNameHint,
          helper: l10n.fullNameHelper,
          controller: _name,
          errorText: _errors['fullName'],
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        gap,
        AppTextField(
          label: l10n.emailLabel,
          hint: l10n.emailHint,
          helper: l10n.emailHelperRegister,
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
        AppTextField(
          label: l10n.phoneLabel,
          hint: l10n.phoneHint,
          helper: l10n.phoneHelper,
          controller: _phone,
          errorText: _errors['phone'],
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.telephoneNumberNational],
          inputFormatters: [
            const WesternDigitsFormatter(),
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(11),
          ],
          ltr: true,
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        gap,
        PasswordField(
          label: l10n.passwordLabel,
          helper: l10n.passwordHelperStrong,
          controller: _password,
          errorText: _errors['password'],
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newPassword],
          enabled: !_loading,
          onChanged: (_) => _onEdited(),
        ),
        const SizedBox(height: AppSpacing.s1),
        PasswordRules(password: _password.text),
        gap,
        TermsCheckbox(
          value: _terms,
          label: l10n.termsLabel,
          errorText: _errors['terms'],
          onChanged: (value) => setState(() {
            _terms = value;
            if (_submitted) _errors = _validate();
          }),
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: _loading ? null : () => context.push(AppRoutes.terms),
            child: Text(l10n.termsReadLink),
          ),
        ),
        gap,
        LoadingButton(
          label: l10n.createAccountButton,
          loadingLabel: l10n.sending,
          isLoading: _loading,
          onPressed: _submit,
        ),
        const SizedBox(height: AppSpacing.s1),
        TextButton(
          onPressed: _loading ? null : () => context.go(AppRoutes.login),
          child: Text(l10n.haveAccount),
        ),
      ],
    );
  }
}