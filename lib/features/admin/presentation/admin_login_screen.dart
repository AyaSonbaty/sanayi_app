import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/worker_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../data/admin_repository.dart';

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// دخول الإدارة (/admin/login). مفيش تسجيل للأدمن: الحساب بيتعمل بالـ seed بس.
/// بيتفتح من رابط «دخول فريق الإدارة» في شاشة الدخول، وفيه رجوع ليها.
/// لو نجح الدخول، الراوتر بيحوّل لوحده للوحة الإدارة.
class AdminLoginScreen extends ConsumerStatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  ConsumerState<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends ConsumerState<AdminLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _emailError;
  String? _passwordError;
  String? _alert;
  bool _alertIsOffline = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;

    final emailError =
        _emailPattern.hasMatch(_email.text.trim()) ? null : l10n.adLoginEmailError;
    final passwordError =
        _password.text.isEmpty ? l10n.adLoginPasswordError : null;

    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
      _alert = null;
    });
    if (emailError != null || passwordError != null) return;

    setState(() => _loading = true);
    try {
      await ref
          .read(adminRepositoryProvider)
          .login(email: _email.text, password: _password.text);
      // الراوتر بيشوف الجلسة الجديدة وبيفتح لوحة الإدارة.
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _alertIsOffline = e.isOffline;
        _alert = e.isOffline
            ? l10n.wkOffline
            : e.code == WorkerCodes.invalidCredentials
                ? l10n.adLoginInvalid
                : workerErrorText(l10n, e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.formPadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.admin_panel_settings_rounded,
                        size: 36,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  Text(
                    l10n.adLoginTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.s1),
                  Text(
                    l10n.adLoginBody,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  if (_alert != null) ...[
                    NoticeBanner(
                      message: _alert!,
                      icon: _alertIsOffline ? Icons.wifi_off_rounded : null,
                    ),
                    const SizedBox(height: AppSpacing.s2),
                  ],
                  AppTextField(
                    label: l10n.adLoginEmailLabel,
                    controller: _email,
                    hint: 'admin@sanayi.app',
                    helper: l10n.adLoginEmailHelper,
                    errorText: _emailError,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    ltr: true,
                  ),
                  const SizedBox(height: AppSpacing.s2),
                  TextField(
                    controller: _password,
                    obscureText: _obscure,
                    textDirection: TextDirection.ltr,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _loading ? null : _submit(),
                    decoration: InputDecoration(
                      labelText: l10n.adLoginPasswordLabel,
                      helperText: l10n.adLoginPasswordHelper,
                      errorText: _passwordError,
                      suffixIcon: IconButton(
                        tooltip: _obscure
                            ? l10n.adShowPassword
                            : l10n.adHidePassword,
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  BusyButton(
                    label: l10n.adLoginButton,
                    isBusy: _loading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  Text(
                    l10n.adLoginFooter,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s1),
                  TextButton.icon(
                    onPressed: _loading
                        ? null
                        : () => context.canPop()
                            ? context.pop()
                            : context.go(AppRoutes.login),
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: Text(l10n.adLoginBackToLogin),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
