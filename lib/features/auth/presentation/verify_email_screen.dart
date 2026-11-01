import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/auth_page.dart';
import '../../../shared/widgets/field_message.dart';
import '../../../shared/widgets/inline_alert.dart';
import '../../../shared/widgets/loading_button.dart';
import '../../../shared/widgets/otp_field.dart';
import '../data/auth_repository.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({
    super.key,
    required this.email,
    this.initialRetrySeconds = 0,
  });

  final String email;

  /// الثواني الباقية قبل ما إعادة الإرسال تتفتح (جاية من شاشة التسجيل أو الدخول).
  final int initialRetrySeconds;

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  static const _codeLength = 6;

  final _otp = TextEditingController();
  Timer? _timer;

  var _secondsLeft = 0;
  var _verifying = false;
  var _resending = false;

  /// الكود غلط (المحاولات لسه باقية).
  var _wrong = false;
  var _attemptsLeft = 0;

  /// الكود منتهي أو المحاولات خلصت: لازم كود جديد.
  var _expired = false;
  String? _expiredMessage;

  var _offline = false;
  var _info = false;
  String? _generalError;

  @override
  void initState() {
    super.initState();
    _setCountdown(widget.initialRetrySeconds);

    // وصلنا من غير إيميل (مثلًا بعد إعادة تشغيل): نرجع للتسجيل.
    if (widget.email.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go(AppRoutes.register);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otp.dispose();
    super.dispose();
  }

  /// بيضبط عدّاد إعادة الإرسال (من غير setState): نناديه جوه setState أو في initState.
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

  bool get _canVerify =>
      _otp.text.length == _codeLength && !_verifying && !_resending;

  static String _homeFor(UserRole role) => switch (role) {
        UserRole.worker => AppRoutes.workerOnboardingStep(1),
        UserRole.customer || UserRole.admin => AppRoutes.home,
      };

  Future<void> _verify() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _verifying = true;
      _wrong = false;
      _offline = false;
      _info = false;
      _generalError = null;
    });

    try {
      final session = await ref.read(authRepositoryProvider).verifyEmail(
            email: widget.email,
            code: _otp.text,
          );
      if (!mounted) return;
      setState(() => _verifying = false);
      context.go(_homeFor(session.user.role));
    } on ApiException catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  Future<void> _resend() async {
    setState(() {
      _resending = true;
      _wrong = false;
      _offline = false;
      _info = false;
      _generalError = null;
    });

    try {
      final sent = await ref.read(authRepositoryProvider).resendOtp(
            email: widget.email,
            purpose: OtpPurpose.verifyEmail,
          );
      if (!mounted) return;
      _otp.clear();
      setState(() {
        _resending = false;
        _expired = false;
        _expiredMessage = null;
        _info = true;
        _setCountdown(sent.retryAfterSeconds);
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  void _showError(ApiException e) {
    final l10n = context.l10n;
    var wrong = false;
    var expired = false;
    var offline = false;
    String? expiredMessage;
    String? general;

    switch (e.code) {
      case ApiCodes.otpInvalid:
        wrong = true;
      case ApiCodes.otpExpired:
        expired = true;
        expiredMessage = l10n.errOtpExpired;
      case ApiCodes.otpTooManyAttempts:
        expired = true;
        expiredMessage = l10n.errOtpTooMany;
      default:
        if (e.isOffline) {
          offline = true;
        } else {
          general = apiErrorText(l10n, e);
        }
    }

    setState(() {
      _verifying = false;
      _resending = false;
      _wrong = wrong;
      _attemptsLeft = e.attemptsLeft ?? 0;
      _expired = expired;
      _expiredMessage = expiredMessage;
      _offline = offline;
      _generalError = general;
      _info = false;
      if (expired) _otp.clear();

      final retry = e.retryAfterSeconds;
      if (retry != null) _setCountdown(retry);
    });
  }

  void _changeEmail() =>
      context.canPop() ? context.pop() : context.go(AppRoutes.register);

  @override
  Widget build(BuildContext context) {
    if (widget.email.isEmpty) return const Scaffold();

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    const gap = SizedBox(height: AppSpacing.s2);

    final busy = _verifying || _resending;
    final resendBlocked = busy || _secondsLeft > 0;
    final mutedBody =
        theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant);

    return AuthPage(
      title: l10n.verifyEmailTitle,
      backFallback: AppRoutes.register,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_expired)
            LoadingButton(
              label: l10n.sendNewCode,
              loadingLabel: l10n.sending,
              isLoading: _resending,
              onPressed: resendBlocked ? null : _resend,
            )
          else
            LoadingButton(
              label: l10n.verifyButton,
              loadingLabel: l10n.sending,
              isLoading: _verifying,
              onPressed: _canVerify ? _verify : null,
            ),
          const SizedBox(height: AppSpacing.s1),
          if (_expired)
            TextButton(
              onPressed: busy ? null : _changeEmail,
              child: Text(l10n.changeEmail),
            )
          else
            TextButton(
              onPressed: resendBlocked ? null : _resend,
              child: Text(l10n.resendCode),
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
            onAction: busy ? null : (_expired ? _resend : _verify),
          ),
          gap,
        ],
        if (_generalError != null) ...[
          InlineAlert(kind: AlertKind.error, message: _generalError!),
          gap,
        ],
        if (_info) ...[
          InlineAlert(kind: AlertKind.info, message: l10n.codeSentInfo),
          gap,
        ],
        const SizedBox(height: AppSpacing.s2),
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _expired ? scheme.errorContainer : scheme.primaryContainer,
            ),
            child: Icon(
              _expired ? Icons.timer_off_outlined : Icons.mail_outline_rounded,
              size: 32,
              color: _expired
                  ? scheme.onErrorContainer
                  : scheme.onPrimaryContainer,
            ),
          ),
        ),
        gap,
        Text(
          l10n.verifyHeading,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.s1),
        Text(l10n.verifyBody, textAlign: TextAlign.center, style: mutedBody),
        const SizedBox(height: AppSpacing.half),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Text(
            widget.email,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        OtpField(
          controller: _otp,
          autofocus: true,
          hasError: _wrong,
          enabled: !busy && !_expired,
          onChanged: (_) => setState(() => _wrong = false),
        ),
        if (_wrong) ...[
          const SizedBox(height: AppSpacing.s1),
          FieldMessage.error(l10n.errOtpInvalid(_attemptsLeft)),
        ],
        if (_expired && _expiredMessage != null) ...[
          const SizedBox(height: AppSpacing.s2),
          InlineAlert(kind: AlertKind.error, message: _expiredMessage!),
        ],
        if (_secondsLeft > 0) ...[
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