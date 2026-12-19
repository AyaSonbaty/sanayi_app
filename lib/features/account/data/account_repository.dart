import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/session/session_store.dart';
import '../domain/account_models.dart';

/// تعديل بيانات الحساب وتغيير كلمة المرور.
class AccountRepository {
  AccountRepository(this._api, this._session);

  final ApiClient _api;
  final SessionStore _session;

  Future<AccountProfile> loadProfile() async =>
      AccountProfile.fromJson(await _api.getJson('/me/profile'));

  /// بعد الحفظ بنحدّث الاسم والهاتف في الجلسة المحفوظة، فالترحيب وشاشة الحساب يتغيّروا فورًا.
  Future<AccountProfile> updateProfile({
    required String fullName,
    required String phone,
    required String? areaId,
  }) async {
    final json = await _api.putJson('/me', data: {
      'fullName': fullName,
      'phone': phone,
      'areaId': areaId,
    });
    final profile = AccountProfile.fromJson(json);

    final current = _session.current;
    if (current != null) {
      await _session.save(
        AuthSession(
          accessToken: current.accessToken,
          accessTokenExpiresAt: current.accessTokenExpiresAt,
          refreshToken: current.refreshToken,
          user: AuthUser.fromJson({
            ...current.user.toJson(),
            'fullName': profile.fullName,
            'phone': profile.phone,
          }),
        ),
      );
    }
    return profile;
  }

  /// السيرفر بيقفل كل الجلسات القديمة ويرجّع جلسة جديدة لنفس الجهاز، فبنحفظها علشان الجهاز ده يكمّل.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final json = await _api.postJson('/auth/change-password', data: {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    });
    await _session.save(AuthSession.fromJson(json));
  }

  /// حذف الحساب نهائيًا (POST /me/delete-account بكلمة المرور). السيرفر بيقفل كل الجلسات،
  /// فلو الطلب نجح بنمسح الجلسة من الجهاز والراوتر بيرجّعنا لشاشة الدخول.
  /// الأخطاء: password في الحقول (incorrect)، أو 409 account_has_active_bookings.
  Future<void> deleteAccount({required String password}) async {
    await _api.postNoContent('/me/delete-account', data: {'password': password});
    await _session.clear();
  }
}

final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => AccountRepository(
    ref.watch(apiClientProvider),
    ref.watch(sessionStoreProvider),
  ),
);
