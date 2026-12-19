import '../../../core/format/cairo_time.dart';
import '../../booking/domain/booking_models.dart';

String _text(Object? value) => (value ?? '').toString();

/// طرف في البلاغ: مقدّم البلاغ أو الطرف المُبلَّغ عنه (الطرف التاني في الحجز).
class AdminReportParty {
  const AdminReportParty({
    required this.userId,
    required this.name,
    required this.role,
    required this.isActive,
    required this.isDeleted,
  });

  factory AdminReportParty.fromJson(Map<String, dynamic> json) =>
      AdminReportParty(
        userId: _text(json['userId']),
        name: _text(json['name']),
        role: _text(json['role']),
        // لو الحقل مش موجود نفترض إن الحساب شغال (الأمان: ما نعرضش «موقوف» بالغلط).
        isActive: json['isActive'] != false,
        isDeleted: json['isDeleted'] == true,
      );

  final String userId;
  final String name;

  /// "Customer" أو "Worker".
  final String role;
  final bool isActive;

  /// صاحب الحساب مسحه بنفسه: مفيش حاجة تتوقف أو ترجع.
  final bool isDeleted;

  bool get isWorker => role == 'Worker';

  /// موقوف من الإدارة (مش محذوف).
  bool get isSuspended => !isActive && !isDeleted;
}

/// بلاغ «الإبلاغ عن مشكلة» على حجز جاري، مع اللي الأدمن محتاجه ياخد قرار.
class AdminReport {
  const AdminReport({
    required this.id,
    required this.bookingId,
    required this.message,
    required this.createdAt,
    required this.status,
    required this.bookingDescription,
    required this.categoryNameAr,
    required this.categoryNameEn,
    required this.reporter,
    required this.reported,
  });

  factory AdminReport.fromJson(Map<String, dynamic> json) => AdminReport(
        id: _text(json['id']),
        bookingId: _text(json['bookingId']),
        message: _text(json['message']),
        createdAt: parseUtc(json['createdAt']),
        status: BookingStatus.parse(json['bookingStatus']),
        bookingDescription: _text(json['bookingDescription']),
        categoryNameAr: _text(json['categoryNameAr']),
        categoryNameEn: _text(json['categoryNameEn']),
        reporter: AdminReportParty.fromJson(
          (json['reporter'] as Map<String, dynamic>?) ?? <String, dynamic>{},
        ),
        reported: AdminReportParty.fromJson(
          (json['reported'] as Map<String, dynamic>?) ?? <String, dynamic>{},
        ),
      );

  final String id;
  final String bookingId;
  final String message;
  final DateTime? createdAt;
  final BookingStatus status;
  final String bookingDescription;
  final String categoryNameAr;
  final String categoryNameEn;
  final AdminReportParty reporter;
  final AdminReportParty reported;

  String categoryName({required bool arabic}) =>
      arabic ? categoryNameAr : categoryNameEn;
}

class AdminReportPage {
  const AdminReportPage({required this.items, required this.total});

  factory AdminReportPage.fromJson(Map<String, dynamic> json) =>
      AdminReportPage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => AdminReport.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (json['total'] as num?)?.toInt() ?? 0,
      );

  final List<AdminReport> items;
  final int total;
}
