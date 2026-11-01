import 'dart:async';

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
import '../../../shared/widgets/icon_circle.dart';
import '../../../shared/widgets/inline_alert.dart';
import '../../../shared/widgets/loading_button.dart';
import '../data/auth_repository.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _email = TextEditingController();
  Timer? _timer;

  var _loading = false;

  /// اتبعت الكود (أو بنتصرف كأنه اتبعت: السيرفر بيرد نفس الرد سواء الإيميل موجود أو لا).
  var _sent = false;
  var _secondsLeft = 0;
  var _offline = false;
  String? _emailError;
  String? _generalError;

  @override
  void dispose() {
    _timer?.cancel();
    _email.dispose();
    super.dispose();
  }

  /// بيضبط عدّاد إعادة الإرسال (من غير setState): نناديه جوه setState.
  void _setCountdown(int seconds) {
    _timer?.cancel();
    _secondsLeft = seconds < 0 ? 0 : seconds;
    if (_secondsLeft == 0) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _secondsLeft -= 1;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          timer.cancel();
        }
      });
    });
  }

  static String _mmss(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  String? _validate() {
    final l10n = context.l10n;
    final email = _email.text.trim();
    if (email.isEmpty) return l10n.errEmailRequired;
    if (!Validators.isEmail(email)) return l10n.errEmailInvalid;
    return null;
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();

    final error = _validate();
    setState(() {
      _emailError = error;
      _generalError = null;
      _offline = false;
    });
    if (error != null) return;

    setState(() => _loading = true);

    try {
      final sent = await ref
          .read(authRepositoryProvider)
          .forgotPassword(_email.text.trim());
      if (!mounted) return;
      setState(() {
        _loading = false;
        _sent = true;
        _setCountdown(sent.retryAfterSeconds);
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      final l10n = context.l10n;
      setState(() {
        _loading = false;
        if (e.isOffline) {
          _offline = true;
        } else if (e.code == ApiCodes.validationFailed) {
          _emailError = l10n.errEmailInvalid;
        } else {
          _generalError = apiErrorText(l10n, e);
        }
      });
    }
  }

  void _continue() {
    context.push(
      Uri(
        path: AppRoutes.resetPassword,
        queryParameters: {'email': _email.text.trim()},
      ).toString(),
    );
  }

  void _backToLogin() =>
      context.canPop() ? context.pop() : context.go(AppRoutes.login);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    const gap = SizedBox(height: AppSpacing.s2);

    return AuthPage(
      title: l10n.forgotTitle,
      backFallback: AppRoutes.login,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_sent)
            LoadingButton(
              label: l10n.continueButton,
              onPressed: _continue,
            )
          else
            LoadingButton(
              label: l10n.sendCodeButton,
              loadingLabel: l10n.sending,
              isLoading: _loading,
              onPressed: _send,
            ),
          const SizedBox(height: AppSpacing.s1),
          if (_sent)
            TextButton(
              onPressed: (_loading || _secondsLeft > 0) ? null : _send,
              child: Text(l10n.resendCode),
            )
          else
            TextButton(
              onPressed: _loading ? null : _backToLogin,
              child: Text(l10n.backToLogin),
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
            onAction: _loading ? null : _send,
          ),
          gap,
        ],
        if (_generalError != null) ...[
          InlineAlert(kind: AlertKind.error, message: _generalError!),
          gap,
        ],
        if (_sent) ...[
          InlineAlert(kind: AlertKind.info, message: l10n.forgotSentInfo),
          gap,
        ],
        const SizedBox(height: AppSpacing.s2),
        const Center(child: IconCircle(icon: Icons.lock_reset_rounded)),
        gap,
        Text(
          l10n.forgotHeading,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.s1),
        Text(
          l10n.forgotBody,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.s3),
        AppTextField(
          label: l10n.emailLabel,
          hint: l10n.emailHint,
          controller: _email,
          errorText: _emailError,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.email],
          ltr: true,
          enabled: !_sent && !_loading,
          onChanged: (_) {
            if (_emailError != null) setState(() => _emailError = null);
          },
          onSubmitted: (_) => _send(),
        ),
        if (_sent && _secondsLeft > 0) ...[
          const SizedBox(height: AppSpacing.s2),
          Text(
            l10n.resendCountdown(_mmss(_secondsLeft)),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}