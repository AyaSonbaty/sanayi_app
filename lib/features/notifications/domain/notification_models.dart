import '../../../core/format/cairo_time.dart';

/// إشعار جاي من السيرفر. النص (العنوان والتفاصيل) جاهز بالعربي من السيرفر.
/// الاسم AppNotification علشان ما يتعارضش مع Notification بتاعة Flutter.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.refType,
    required this.refId,
    required this.isRead,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) => AppNotification(
        id: (json['id'] ?? '').toString(),
        type: (json['type'] ?? '').toString(),
        title: (json['title'] ?? '').toString(),
        body: (json['body'] ?? '').toString(),
        refType: json['refType'] as String?,
        refId: json['refId']?.toString(),
        isRead: json['isRead'] == true,
        createdAt: parseUtc(json['createdAt']),
      );

  final String id;
  final String type;
  final String title;
  final String body;

  /// "Booking" أو "Verification".
  final String? refType;
  final String? refId;
  final bool isRead;
  final DateTime? createdAt;

  bool get pointsToBooking => refType == 'Booking' && refId != null;
  bool get pointsToVerification => refType == 'Verification';

  AppNotification asRead() => AppNotification(
        id: id,
        type: type,
        title: title,
        body: body,
        refType: refType,
        refId: refId,
        isRead: true,
        createdAt: createdAt,
      );
}

class NotificationPage {
  const NotificationPage({
    required this.items,
    required this.total,
    required this.unreadCount,
  });

  factory NotificationPage.fromJson(Map<String, dynamic> json) => NotificationPage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (json['total'] as num?)?.toInt() ?? 0,
        unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
      );

  final List<AppNotification> items;
  final int total;
  final int unreadCount;
}
