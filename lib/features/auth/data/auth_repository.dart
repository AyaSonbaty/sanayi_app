import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/providers.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/session/session_store.dart';

/// "اتبعت كود". الشاشة بتبدأ العدّاد (00:60) من retryAfterSeconds.
class OtpSent {
  const OtpSent({required this.email, required this.retryAfterSeconds});

  factory OtpSent.fromJson(Map<String, dynamic> json) => OtpSent(
        email: json['email'] as String,
        retryAfterSeconds: (json['retryAfterSeconds'] as num).toInt(),
      );

  final String email;
  final int retryAfterSeconds;
}

enum OtpPurpose {
  verifyEmail('VerifyEmail'),
  resetPassword('ResetPassword');

  const OtpPurpose(this.apiName);

  final String apiName;
}

/// كل مكالمات الحساب. أي دخول ناجح بيحفظ الجلسة هنا، فالباقي (الـ ApiClient والراوتر) بيشوفها.
/// كل دالة ممكن ترمي [ApiException].
class AuthRepository {
  AuthRepository(this._api, this._session);

  final ApiClient _api;
  final SessionStore _session;

  /// بيعمل الحساب (غير مؤكد) ويبعت كود على الإيميل.
  Future<OtpSent> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
    required bool acceptedTerms,
  }) async {
    final json = await _api.postJson('/auth/register', data: {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role.apiName,
      'acceptedTerms': acceptedTerms,
    });
    return OtpSent.fromJson(json);
  }

  /// بيأكّد الإيميل ويدخّل المستخدم تلقائيًا.
  Future<AuthSession> verifyEmail({
    required String email,
    required String code,
  }) =>
      _signIn(() => _api.postJson('/auth/verify-email', data: {
            'email': email,
            'code': code,
          }));

  Future<OtpSent> resendOtp({
    required String email,
    required OtpPurpose purpose,
  }) async {
    final json = await _api.postJson('/auth/resend-otp', data: {
      'email': email,
      'purpose': purpose.apiName,
    });
    return OtpSent.fromJson(json);
  }

  /// لو الإيميل مش مؤكد بيرمي ApiException(email_not_confirmed) ومعاها retryAfterSeconds.
  Future<AuthSession> login({
    required String email,
    required String password,
  }) =>
      _signIn(() => _api.postJson('/auth/login', data: {
            'email': email,
            'password': password,
          }));

  Future<AuthSession> adminLogin({
    required String email,
    required String password,
  }) =>
      _signIn(() => _api.postJson('/auth/admin-login', data: {
            'email': email,
            'password': password,
          }));

  Future<OtpSent> forgotPassword(String email) async {
    final json = await _api.postJson('/auth/forgot-password', data: {
      'email': email,
    });
    return OtpSent.fromJson(json);
  }

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) =>
      _api.postNoContent('/auth/reset-password', data: {
        'email': email,
        'code': code,
        'newPassword': newPassword,
      });

  /// بيخرّج المستخدم. لو مفيش إنترنت بيخرّجه على الجهاز برضه.
  Future<void> logout() async {
    final current = _session.current;
    if (current != null) {
      try {
        await _api.postNoContent('/auth/logout', data: {
          'refreshToken': current.refreshToken,
        });
      } on ApiException {
        // مش مهم: الجلسة هتتمسح من الجهاز في كل الأحوال.
      }
    }
    await _session.clear();
  }

  /// بيانات المستخدم الحالي من السيرفر (بيستخدم التوكن).
  Future<AuthUser> me() async => AuthUser.fromJson(await _api.getJson('/me'));

  Future<AuthSession> _signIn(
    Future<Map<String, dynamic>> Function() call,
  ) async {
    final session = AuthSession.fromJson(await call());
    await _session.save(session);
    return session;
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(sessionStoreProvider),
  ),
);