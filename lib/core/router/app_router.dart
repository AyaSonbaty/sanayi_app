import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/account/presentation/change_password_screen.dart';
import '../../features/account/presentation/delete_account_screen.dart';
import '../../features/account/presentation/edit_profile_screen.dart';
import '../../features/account/presentation/language_settings_screen.dart';
import '../../features/admin/presentation/admin_categories_screen.dart';
import '../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../features/admin/presentation/admin_file_review_screen.dart';
import '../../features/admin/presentation/admin_login_screen.dart';
import '../../features/admin/presentation/admin_queue_screen.dart';
import '../../features/admin/presentation/admin_reports_screen.dart';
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
import '../../features/booking/presentation/booking_detail_screen.dart';
import '../../features/booking/presentation/booking_sent_screen.dart';
import '../../features/booking/presentation/bookings_screen.dart';
import '../../features/booking/presentation/new_booking_screen.dart';
import '../../features/booking/presentation/report_screen.dart';
import '../../features/customer/presentation/customer_home_screen.dart';
import '../../features/customer/presentation/customer_shell.dart';
import '../../features/discovery/presentation/worker_profile_screen.dart';
import '../../features/discovery/presentation/worker_reviews_screen.dart';
import '../../features/discovery/presentation/workers_search_screen.dart';
import '../../features/legal/presentation/terms_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/review/presentation/review_screen.dart';
import '../../features/shared/presentation/account_screen.dart';
import '../../features/worker/presentation/edit_worker_profile_screen.dart';
import '../../features/worker/presentation/verification_status_screen.dart';
import '../../features/worker/presentation/worker_dashboard_screen.dart';
import '../../features/worker/presentation/worker_onboarding_screen.dart';
import '../../features/worker/presentation/worker_requests_screen.dart';
import '../../features/worker/presentation/worker_resubmit_screen.dart';
import '../../features/worker/presentation/worker_shell.dart';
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

  /// الشروط وسياسة الخصوصية (مفتوحة قبل الدخول وبعده). `?tab=privacy` لتبويب الخصوصية.
  static const terms = '/terms';

  // العميل: تبويبات الشريط السفلي
  static const home = '/home';
  static const bookings = '/bookings';
  static const notifications = '/notifications';
  static const profile = '/profile';

  // العميل: شاشات فوق الشريط
  static const workers = '/workers';
  static const bookingNew = '/bookings/new';
  static const bookingSent = '/bookings/sent';

  static String workerProfile(String id) => '/workers/$id';
  static String workerReviews(String id) => '/workers/$id/reviews';
  static String bookingNewFor(String workerId) => '$bookingNew?workerId=$workerId';

  /// «تم إرسال طلبك» مع تنبيه إن [photosFailed] صور ما اترفعتش.
  static String bookingSentWith({required int photosFailed}) =>
      '$bookingSent?photosFailed=$photosFailed';
  static String bookingDetail(String id) => '/bookings/$id';
  static String bookingReport(String id) => '/bookings/$id/report';
  static String bookingReview(String id) => '/bookings/$id/review';

  // الصنايعي
  static const workerOnboarding = '/worker/onboarding/:step';
  static const workerDashboard = '/worker/dashboard';
  static const workerRequests = '/worker/requests';
  static const workerNotifications = '/worker/notifications';
  static const workerAccount = '/worker/account';
  static const workerVerification = '/worker/verification';
  static const workerResubmit = '/worker/verification/resubmit';

  static String workerOnboardingStep(int step) => '/worker/onboarding/$step';
  static String workerRequestDetail(String id) => '/worker/requests/$id';
  static String workerRequestReport(String id) => '/worker/requests/$id/report';

  // الأدمن
  static const adminLogin = '/admin/login';
  static const adminDashboard = '/admin/dashboard';
  static const adminVerification = '/admin/verification';
  static const adminVerificationDetail = '/admin/verification/:workerId';
  static const adminCategories = '/admin/categories';
  static const adminAccount = '/admin/account';

  /// بلاغات المشاكل (شاشة فوق الشريط السفلي، من لوحة الإدارة).
  static const adminReports = '/admin/reports';

  static String adminVerificationOf(String workerId) =>
      '/admin/verification/$workerId';

  // صفحات «حسابي» الفرعية. لكل دور مساره، علشان كل دور يفضل جوه منطقته (شوف _redirect).
  static const profileEdit = '/profile/edit';
  static const profileLanguage = '/profile/language';
  static const profilePassword = '/profile/password';
  static const profileDelete = '/profile/delete';
  static const workerAccountEdit = '/worker/account/edit';
  static const workerAccountLanguage = '/worker/account/language';
  static const workerAccountPassword = '/worker/account/password';
  static const workerAccountDelete = '/worker/account/delete';

  /// تعديل ملف العمل (الصنايعي الموثّق: السعر والنبذة والتخصصات والمناطق).
  static const workerProfileEdit = '/worker/account/profile';
  static const adminAccountLanguage = '/admin/account/language';
  static const adminAccountPassword = '/admin/account/password';

  static String accountEdit(UserRole role) => switch (role) {
        UserRole.worker => workerAccountEdit,
        UserRole.customer => profileEdit,
        UserRole.admin => adminAccount,
      };

  static String accountLanguage(UserRole role) => switch (role) {
        UserRole.worker => workerAccountLanguage,
        UserRole.customer => profileLanguage,
        UserRole.admin => adminAccountLanguage,
      };

  static String accountPassword(UserRole role) => switch (role) {
        UserRole.worker => workerAccountPassword,
        UserRole.customer => profilePassword,
        UserRole.admin => adminAccountPassword,
      };

  /// حذف الحساب: للعميل والصنايعي بس (الأدمن مالوش حذف).
  static String accountDelete(UserRole role) => switch (role) {
        UserRole.worker => workerAccountDelete,
        UserRole.customer => profileDelete,
        UserRole.admin => adminAccount,
      };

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

/// جذور منطقة العميل. المقارنة بالمقطع الكامل علشان `/worker` (الصنايعي) و`/workers` (بحث العميل)
/// ما يتلخبطوش.
const _customerRoots = [
  AppRoutes.home,
  AppRoutes.workers,
  AppRoutes.bookings,
  AppRoutes.notifications,
  AppRoutes.profile,
];

bool _inArea(String path, String root) =>
    path == root || path.startsWith('$root/');

String? _redirect(AuthSession? session, String path) {
  final isAdminLogin = path == AppRoutes.adminLogin;
  final inAdmin = _inArea(path, '/admin');
  final inWorker = _inArea(path, '/worker');
  final inCustomer = _customerRoots.any((root) => _inArea(path, root));

  if (session != null) {
    final role = session.user.role;
    final home = AppRoutes.homeFor(role);

    // المسجّل دخوله ما يرجعش لشاشات الدخول (لا العادية ولا بتاعة الأدمن).
    if (_authPaths.contains(path) || isAdminLogin) return home;

    // كل دور يفضل في منطقته.
    if (inAdmin && role != UserRole.admin) return home;
    if (inWorker && role != UserRole.worker) return home;
    if (inCustomer && role != UserRole.customer) return home;
    return null;
  }

  if (isAdminLogin) return null;
  if (inAdmin) return AppRoutes.adminLogin;
  if (inWorker || inCustomer) return AppRoutes.login;
  return null;
}

/// نقطة البداية. للتجربة: `--dart-define=START_ROUTE=/admin/login` بيفتح دخول الأدمن مباشرة.
/// (في التطبيق العادي دخول الإدارة من رابط «دخول فريق الإدارة» في شاشة الدخول.)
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
      GoRoute(
        path: AppRoutes.terms,
        builder: (context, state) =>
            TermsScreen(initialTab: state.uri.queryParameters['tab']),
      ),

      // ───── العميل: شاشات فوق الشريط السفلي ─────
      // المسارات الثابتة (/bookings/new, /bookings/sent) قبل مسار الـ id علشان ما يتاخدوش كـ id.
      GoRoute(
        path: AppRoutes.workers,
        builder: (context, state) => WorkersSearchScreen(
          initialCategoryId: state.uri.queryParameters['categoryId'],
          initialAreaId: state.uri.queryParameters['areaId'],
          autofocusSearch: state.uri.queryParameters['focus'] == '1',
        ),
      ),
      GoRoute(
        path: '/workers/:workerId',
        builder: (context, state) =>
            WorkerProfileScreen(workerId: state.pathParameters['workerId']!),
      ),
      GoRoute(
        path: '/workers/:workerId/reviews',
        builder: (context, state) =>
            WorkerReviewsScreen(workerId: state.pathParameters['workerId']!),
      ),
      GoRoute(
        path: AppRoutes.bookingNew,
        // من غير workerId مفيش حجز نبنيه: نرجّع للبحث.
        redirect: (context, state) =>
            (state.uri.queryParameters['workerId'] ?? '').isEmpty
                ? AppRoutes.workers
                : null,
        builder: (context, state) => NewBookingScreen(
          workerId: state.uri.queryParameters['workerId'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.bookingSent,
        builder: (context, state) => BookingSentScreen(
          photosFailed:
              int.tryParse(state.uri.queryParameters['photosFailed'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: '/bookings/:bookingId',
        builder: (context, state) =>
            BookingDetailScreen(bookingId: state.pathParameters['bookingId']!),
      ),
      GoRoute(
        path: '/bookings/:bookingId/report',
        builder: (context, state) => ReportScreen(
          bookingId: state.pathParameters['bookingId']!,
          forWorker: false,
        ),
      ),
      GoRoute(
        path: '/bookings/:bookingId/review',
        builder: (context, state) =>
            ReviewScreen(bookingId: state.pathParameters['bookingId']!),
      ),
      GoRoute(
        path: AppRoutes.profileEdit,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileLanguage,
        builder: (context, state) => const LanguageSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.profilePassword,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileDelete,
        builder: (context, state) => const DeleteAccountScreen(),
      ),

      // ───── العميل: الشريط السفلي ─────
      ShellRoute(
        builder: (context, state, child) =>
            CustomerShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const CustomerHomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.bookings,
            builder: (context, state) => const BookingsScreen(),
          ),
          GoRoute(
            path: AppRoutes.notifications,
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: AppRoutes.profile,
            builder: (context, state) => const AccountScreen(),
          ),
        ],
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
      GoRoute(
        path: '/worker/requests/:requestId',
        builder: (context, state) => BookingDetailScreen(
          bookingId: state.pathParameters['requestId']!,
          forWorker: true,
        ),
      ),
      GoRoute(
        path: '/worker/requests/:requestId/report',
        builder: (context, state) => ReportScreen(
          bookingId: state.pathParameters['requestId']!,
          forWorker: true,
        ),
      ),
      GoRoute(
        path: AppRoutes.workerAccountEdit,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.workerAccountLanguage,
        builder: (context, state) => const LanguageSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.workerAccountPassword,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.workerAccountDelete,
        builder: (context, state) => const DeleteAccountScreen(),
      ),
      GoRoute(
        path: AppRoutes.workerProfileEdit,
        builder: (context, state) => const EditWorkerProfileScreen(),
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
            builder: (context, state) => WorkerRequestsScreen(
              initialTab: state.uri.queryParameters['tab'],
            ),
          ),
          GoRoute(
            path: AppRoutes.workerNotifications,
            builder: (context, state) => const NotificationsScreen(),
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
      GoRoute(
        path: AppRoutes.adminReports,
        builder: (context, state) => const AdminReportsScreen(),
      ),
      GoRoute(
        path: AppRoutes.adminAccountLanguage,
        builder: (context, state) => const LanguageSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.adminAccountPassword,
        builder: (context, state) => const ChangePasswordScreen(),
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
            builder: (context, state) => const AdminCategoriesScreen(),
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
