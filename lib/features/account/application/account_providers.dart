import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/locale/locale_provider.dart';
import '../../shared/application/load_notifier.dart';
import '../data/account_repository.dart';
import '../domain/account_models.dart';

/// بيانات حساب المستخدم الحالي (شاشة «تعديل البيانات»).
class AccountProfileNotifier extends LoadNotifier<AccountProfile> {
  @override
  Future<AccountProfile> fetch() =>
      ref.read(accountRepositoryProvider).loadProfile();
}

final accountProfileProvider =
    NotifierProvider<AccountProfileNotifier, Load<AccountProfile>>(
  AccountProfileNotifier.new,
);

/// مفتاح «إشعارات الحجوزات» في شاشة الحساب. بيتحفظ على الجهاز، ومجهّز لما نضيف إشعارات الدفع
/// (الإشعارات داخل التطبيق بتفضل شغّالة دايمًا).
class BookingNotificationsNotifier extends Notifier<bool> {
  static const _key = 'pref_booking_notifications';

  @override
  bool build() => ref.read(sharedPreferencesProvider).getBool(_key) ?? true;

  Future<void> setEnabled(bool value) async {
    state = value;
    await ref.read(sharedPreferencesProvider).setBool(_key, value);
  }
}

final bookingNotificationsProvider =
    NotifierProvider<BookingNotificationsNotifier, bool>(
  BookingNotificationsNotifier.new,
);
