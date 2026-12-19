import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../auth/application/session_provider.dart';
import '../../shared/application/paged_notifier.dart';
import '../data/notification_repository.dart';
import '../domain/notification_models.dart';

/// عدد الإشعارات غير المقروءة (للنقطة على أيقونة الإشعارات في الشريط السفلي).
/// بيتحدّث من [UnreadPoller] كل 15 ثانية والتطبيق ظاهر، ومن قايمة الإشعارات نفسها.
class UnreadCountNotifier extends Notifier<int> {
  int _generation = 0;

  @override
  int build() {
    final generation = ++_generation;
    final who = ref.watch(sessionProvider.select((s) => s?.user.email));
    if (who == null) return 0;

    Future<void>.microtask(() {
      if (generation == _generation) refresh();
    });
    return 0;
  }

  Future<void> refresh() async {
    final generation = _generation;
    try {
      final count = await ref.read(notificationRepositoryProvider).unreadCount();
      if (generation == _generation) state = count;
    } on ApiException {
      // مفيش اتصال: نسيب الرقم اللي كان معروض.
    }
  }

  void set(int count) => state = count < 0 ? 0 : count;
}

final unreadCountProvider =
    NotifierProvider<UnreadCountNotifier, int>(UnreadCountNotifier.new);

/// قايمة الإشعارات (الأحدث الأول).
class NotificationsNotifier extends PagedNotifier<AppNotification> {
  @override
  String idOf(AppNotification item) => item.id;

  @override
  Future<PageResult<AppNotification>> fetchPage(int page, int pageSize) async {
    final result = await ref
        .read(notificationRepositoryProvider)
        .list(page: page, pageSize: pageSize);
    if (page == 1) ref.read(unreadCountProvider.notifier).set(result.unreadCount);
    return PageResult(items: result.items, total: result.total);
  }

  /// تعليم إشعار واحد كمقروء: بنغيّره في القايمة فورًا، وبعدين نبلّغ السيرفر.
  Future<void> markRead(String id) async {
    final current = state;
    final updated = [
      for (final item in current.typed()) item.id == id ? item.asRead() : item,
    ];
    final wasUnread = current.typed().any((n) => n.id == id && !n.isRead);
    state = current.next(items: updated, loaded: current.loaded);

    if (!wasUnread) return;
    final count = ref.read(unreadCountProvider);
    ref.read(unreadCountProvider.notifier).set(count - 1);
    try {
      await ref.read(notificationRepositoryProvider).markRead(id);
    } on ApiException {
      // لو فشلت، العدّاد هيتصحّح في أقرب تحديث.
      ref.read(unreadCountProvider.notifier).refresh();
    }
  }

  Future<void> markAllRead() async {
    final current = state;
    state = current.next(
      items: [for (final item in current.typed()) item.asRead()],
      loaded: current.loaded,
    );
    ref.read(unreadCountProvider.notifier).set(0);
    try {
      await ref.read(notificationRepositoryProvider).markAllRead();
    } on ApiException {
      ref.read(unreadCountProvider.notifier).refresh();
      await reload();
    }
  }
}

final notificationsProvider =
    NotifierProvider<NotificationsNotifier, PagedState<AppNotification>>(
  NotificationsNotifier.new,
);
