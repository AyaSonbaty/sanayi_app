import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/application/session_provider.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/language_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/reset_password_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/shared/presentation/signed_in_placeholder.dart';
import '../session/auth_models.dart';

abstract final class AppRoutes {
  static const splash = '/splash';
  static const language = '/language';
  static const welcome = '/welcome';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const resetPassword = '/reset-password';

  static const home = '/home';
  static const workerOnboarding = '/worker/onboarding/:step';

  static String workerOnboardingStep(int step) => '/worker/onboarding/$step';

  /// الوجهة بعد تسجيل الدخول حسب الدور (مؤقتة لحد ما نبني الشاشات الحقيقية).
  static String homeFor(UserRole role) => switch (role) {
        UserRole.worker => workerOnboardingStep(1),
        UserRole.customer || UserRole.admin => home,
      };
}

/// شاشات المصادقة: المسجّل دخوله ما يشوفهاش.
const _authPaths = {
  AppRoutes.language,
  AppRoutes.welcome,
  AppRoutes.register,
  AppRoutes.verifyEmail,
  AppRoutes.login,
  AppRoutes.forgotPassword,
  AppRoutes.resetPassword,
};

/// الشاشات المحمية: بتحتاج جلسة. (هنزوّد عليها مع كل مرحلة.)
const _protectedPrefixes = ['/home', '/worker', '/admin'];

String? _redirect(AuthSession? session, String path) {
  if (session != null && _authPaths.contains(path)) {
    return AppRoutes.homeFor(session.user.role);
  }
  if (session == null && _protectedPrefixes.any(path.startsWith)) {
    return AppRoutes.login;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  // الراوتر بيعيد الحساب كل ما الجلسة تتغير (دخول، خروج، أو إلغاء من السيرفر).
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (previous, next) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) =>
        _redirect(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.language,
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (context, state) => VerifyEmailScreen(
          email: state.uri.queryParameters['email'] ?? '',
          initialRetrySeconds:
              int.tryParse(state.uri.queryParameters['retry'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => ResetPasswordScreen(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      // مؤقتتان: الرئيسية للعميل (المرحلة 3) وتسجيل الصنايعي (المرحلة 2)
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const SignedInPlaceholder(),
      ),
      GoRoute(
        path: AppRoutes.workerOnboarding,
        builder: (context, state) => const SignedInPlaceholder(),
      ),
    ],
  );
});