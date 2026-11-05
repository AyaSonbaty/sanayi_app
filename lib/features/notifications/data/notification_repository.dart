import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../domain/notification_models.dart';

class NotificationRepository {
  NotificationRepository(this._api);

  final ApiClient _api;

  Future<NotificationPage> list({required int page, required int pageSize}) async =>
      NotificationPage.fromJson(
        await _api.getJson(
          '/notifications',
          query: {'page': page, 'pageSize': pageSize},
        ),
      );

  Future<int> unreadCount() async {
    final json = await _api.getJson('/notifications/unread-count');
    return (json['count'] as num?)?.toInt() ?? 0;
  }

  Future<void> markRead(String id) =>
      _api.postNoContent('/notifications/$id/read');

  Future<void> markAllRead() => _api.postNoContent('/notifications/read-all');
}

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => NotificationRepository(ref.watch(apiClientProvider)),
);
