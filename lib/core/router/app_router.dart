import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../features/admin/presentation/admin_file_review_screen.dart';
import '../../features/admin/presentation/admin_login_screen.dart';
import '../../features/admin/presentation/admin_queue_screen.dart';
import '../../features/admin/presentation/admin_shell.dart';
import '../../features/auth/application/session_provider.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/language_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/reset_password_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/shared/presentation/account_screen.dart';
import '../../features/shared/presentation/signed_in_placeholder.dart';
import '../../features/shared/presentation/stub_screen.dart';
import '../../features/worker/presentation/verification_status_screen.dart';
import '../../features/worker/presentation/worker_dashboard_screen.dart';
import '../../features/worker/presentation/worker_onboarding_screen.dart';
import '../../features/worker/presentation/worker_resubmit_screen.dart';
import '../../features/worker/presentation/worker_shell.dart';
import '../l10n_x.dart';
import '../session/auth_models.dart';

abstract final class AppRoutes {
  // المصادقة
  static const splash = '/splash';
  static const language = '/language';
  static const welcome = '/welcome';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const resetPassword = '/reset-password';

  // العميل (مؤقتة لحد المرحلة 3)
  static const home = '/home';

  // الصنايعي
  static const workerOnboarding = '/worker/onboarding/:step';
  static const workerDashboard = '/worker/dashboard';
  static const workerRequests = '/worker/requests';
  static const workerNotifications = '/worker/notifications';
  static const workerAccount = '/worker/account';
  static const workerVerification = '/worker/verification';
  static const workerResubmit = '/worker/verification/resubmit';

  static String workerOnboardingStep(int step) => '/worker/onboarding/$step';

  // الأدمن
  static const adminLogin = '/admin/login';
  static const adminDashboard = '/admin/dashboard';
  static const adminVerification = '/admin/verification';
  static const adminVerificationDetail = '/admin/verification/:workerId';
  static const adminCategories = '/admin/categories';
  static const adminAccount = '/admin/account';

  static String adminVerificationOf(String workerId) =>
      '/admin/verification/$workerId';

  /// الوجهة بعد تسجيل الدخول حسب الدور.
  static String homeFor(UserRole role) => switch (role) {
        UserRole.worker => workerDashboard,
        UserRole.admin => adminDashboard,
        UserRole.customer => home,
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

/// الشاشات المحمية: بتحتاج جلسة.
const _protectedPrefixes = ['/home', '/worker', '/admin'];

String? _redirect(AuthSession? session, String path) {
  final isAdminLogin = path == AppRoutes.adminLogin;

  if (session != null) {
    final role = session.user.role;
    final home = AppRoutes.homeFor(role);

    // المسجّل دخوله ما يرجعش لشاشات الدخول (لا العادية ولا بتاعة الأدمن).
    if (_authPaths.contains(path) || isAdminLogin) return home;

    // كل دور يفضل في منطقته.
    if (path.startsWith('/admin') && role != UserRole.admin) return home;
    if (path.startsWith('/worker') && role != UserRole.worker) return home;
    if (path.startsWith('/home') && role != UserRole.customer) return home;
    return null;
  }

  if (isAdminLogin) return null;
  if (path.startsWith('/admin')) return AppRoutes.adminLogin;
  if (_protectedPrefixes.any(path.startsWith)) return AppRoutes.login;
  return null;
}

/// نقطة البداية. للتجربة: `--dart-define=START_ROUTE=/admin/login` بيفتح دخول الأدمن مباشرة
/// (مفيش زرار ليه في التطبيق العادي).
const _startRoute = String.fromEnvironment(
  'START_ROUTE',
  defaultValue: AppRoutes.splash,
);

final routerProvider = Provider<GoRouter>((ref) {
  // الراوتر بيعيد الحساب كل ما الجلسة تتغير (دخول، خروج، أو إلغاء من السيرفر).
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (previous, next) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: _startRoute,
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

      // العميل: مؤقتة لحد المرحلة 3.
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const SignedInPlaceholder(),
      ),

      // ───── الصنايعي ─────
      GoRoute(
        path: AppRoutes.workerOnboarding,
        builder: (context, state) => WorkerOnboardingScreen(
          step: int.tryParse(state.pathParameters['step'] ?? '') ?? 1,
        ),
      ),
      GoRoute(
        path: AppRoutes.workerVerification,
        builder: (context, state) => const VerificationStatusScreen(),
        routes: [
          GoRoute(
            path: 'resubmit',
            builder: (context, state) => const WorkerResubmitScreen(),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) =>
            WorkerShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.workerDashboard,
            builder: (context, state) => const WorkerDashboardScreen(),
          ),
          GoRoute(
            path: AppRoutes.workerRequests,
            builder: (context, state) => StubScreen(
              title: context.l10n.wkNavRequests,
              icon: Icons.assignment_outlined,
            ),
          ),
          GoRoute(
            path: AppRoutes.workerNotifications,
            builder: (context, state) => StubScreen(
              title: context.l10n.wkNavNotifications,
              icon: Icons.notifications_none_rounded,
            ),
          ),
          GoRoute(
            path: AppRoutes.workerAccount,
            builder: (context, state) => const AccountScreen(),
          ),
        ],
      ),

      // ───── الأدمن ─────
      GoRoute(
        path: AppRoutes.adminLogin,
        builder: (context, state) => const AdminLoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.adminVerificationDetail,
        builder: (context, state) => AdminFileReviewScreen(
          workerId: state.pathParameters['workerId']!,
        ),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            AdminShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.adminDashboard,
            builder: (context, state) => const AdminDashboardScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminVerification,
            builder: (context, state) => AdminQueueScreen(
              initialStatus: state.uri.queryParameters['status'],
            ),
          ),
          GoRoute(
            path: AppRoutes.adminCategories,
            builder: (context, state) => StubScreen(
              title: context.l10n.adNavCategories,
              icon: Icons.category_outlined,
            ),
          ),
          GoRoute(
            path: AppRoutes.adminAccount,
            builder: (context, state) => const AccountScreen(),
          ),
        ],
      ),
    ],
  );
});
