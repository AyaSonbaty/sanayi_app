import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/providers.dart';
import '../../../core/session/auth_models.dart';
import '../data/auth_repository.dart';

/// الجلسة الحالية (null = مفيش مستخدم مسجّل).
/// بتتحدّث لوحدها مع أي دخول أو خروج أو تجديد توكن، والراوتر والشاشات بتتفرج عليها.
class SessionNotifier extends Notifier<AuthSession?> {
  @override
  AuthSession? build() {
    final store = ref.read(sessionStoreProvider);
    final subscription = store.changes.listen((session) => state = session);
    ref.onDispose(subscription.cancel);
    return store.current;
  }
}

final sessionProvider =
    NotifierProvider<SessionNotifier, AuthSession?>(SessionNotifier.new);

/// المستخدم الحالي بس.
final currentUserProvider = Provider<AuthUser?>(
  (ref) => ref.watch(sessionProvider)?.user,
);

/// بيتأكد مرة واحدة عند فتح التطبيق إن الجلسة المحفوظة لسه صالحة:
/// - الـ access token خلص: الـ ApiClient بيجدده لوحده.
/// - السيرفر رفض الـ refresh token: الـ ApiClient بيمسح الجلسة والراوتر يرجّع لشاشة الدخول.
/// - مفيش اتصال: بنسيب الجلسة زي ما هي.
final sessionValidationProvider = FutureProvider<void>((ref) async {
  if (ref.read(sessionProvider) == null) return;

  try {
    await ref.read(authRepositoryProvider).me();
  } on ApiException {
    // الأخطاء دي اتعاملت معاها جوه ApiClient، ومحتاجين بس ما نكسرش فتح التطبيق.
  }
});