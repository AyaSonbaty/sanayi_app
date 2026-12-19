import 'package:flutter_riverpod/flutter_riverpod.dart';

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
