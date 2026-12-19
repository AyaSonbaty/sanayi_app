import '../../../core/format/cairo_time.dart';

/// حالة الحجز. الأسماء عند الـ API بحرف كبير في الأول (InProgress...).
enum BookingStatus {
  pending,
  accepted,
  inProgress,
  completed,
  rejected,
  cancelled;

  String get apiName => name[0].toUpperCase() + name.substring(1);

  /// نشط = لسه شغال (انتظار أو مقبول أو جاري).
  bool get isActive =>
      this == BookingStatus.pending ||
      this == BookingStatus.accepted ||
      this == BookingStatus.inProgress;

  /// الرقم والعنوان ظاهرين للطرفين في الحالات دي بس (والسيرفر هو اللي بيفرض ده).
  bool get showsContact =>
      this == BookingStatus.accepted ||
      this == BookingStatus.inProgress ||
      this == BookingStatus.completed;

  static BookingStatus parse(Object? value) {
    final text = (value ?? '').toString().toLowerCase();
    for (final status in values) {
      if (status.name.toLowerCase() == text) return status;
    }
    return BookingStatus.pending;
  }
}

/// الإجراءات اللي السيرفر بيقول إن الطرف الحالي يقدر يعملها دلوقتي.
abstract final class BookingActions {
  static const accept = 'accept';
  static const reject = 'reject';
  static const cancel = 'cancel';
  static const start = 'start';
  static const complete = 'complete';
  static const report = 'report';
  static const review = 'review';

  /// التقييم موجود ولسه جوه مهلة التعديل (7 أيام).
  static const editReview = 'editReview';
}

/// أنواع خطوات المسار الزمني.
enum BookingEventType {
  created,
  accepted,
  rejected,
  cancelled,
  started,
  completed;

  static BookingEventType parse(Object? value) {
    final text = (value ?? '').toString().toLowerCase();
    for (final type in values) {
      if (type.name.toLowerCase() == text) return type;
    }
    return BookingEventType.created;
  }
}

String _text(Object? value) => (value ?? '').toString();

int _int(Object? value) => (value as num?)?.toInt() ?? 0;

/// سطر في قايمة الحجوزات (للعميل: اسم الصنايعي، وللصنايعي: اسم العميل).
class BookingSummary {
  const BookingSummary({
    required this.id,
    required this.status,
    required this.categoryId,
    required this.categoryNameAr,
    required this.categoryNameEn,
    required this.categoryIcon,
    required this.description,
    required this.counterpartName,
    required this.priceFrom,
    required this.areaNameAr,
    required this.areaNameEn,
    required this.requestedAt,
    required this.createdAt,
    required this.acceptedAt,
    required this.startedAt,
    required this.completedAt,
    required this.contactLocked,
  });

  factory BookingSummary.fromJson(Map<String, dynamic> json) => BookingSummary(
        id: _text(json['id']),
        status: BookingStatus.parse(json['status']),
        categoryId: _text(json['categoryId']),
        categoryNameAr: _text(json['categoryNameAr']),
        categoryNameEn: _text(json['categoryNameEn']),
        categoryIcon: _text(json['categoryIcon']),
        description: _text(json['description']),
        counterpartName: _text(json['counterpartName']),
        priceFrom: _int(json['priceFrom']),
        areaNameAr: _text(json['areaNameAr']),
        areaNameEn: _text(json['areaNameEn']),
        requestedAt: parseUtc(json['requestedAt']),
        createdAt: parseUtc(json['createdAt']),
        acceptedAt: parseUtc(json['acceptedAt']),
        startedAt: parseUtc(json['startedAt']),
        completedAt: parseUtc(json['completedAt']),
        contactLocked: json['contactLocked'] == true,
      );

  final String id;
  final BookingStatus status;
  final String categoryId;
  final String categoryNameAr;
  final String categoryNameEn;
  final String categoryIcon;
  final String description;
  final String counterpartName;
  final int priceFrom;
  final String areaNameAr;
  final String areaNameEn;
  final DateTime? requestedAt;
  final DateTime? createdAt;
  final DateTime? acceptedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final bool contactLocked;

  String categoryName({required bool arabic}) =>
      arabic ? categoryNameAr : categoryNameEn;

  String areaName({required bool arabic}) => arabic ? areaNameAr : areaNameEn;

  /// التاريخ المناسب لحالة الحجز: التنفيذ للمكتمل، والموعد للباقي.
  DateTime? get displayDate =>
      status == BookingStatus.completed ? (completedAt ?? requestedAt) : requestedAt;
}

class BookingPage {
  const BookingPage({required this.items, required this.total});

  factory BookingPage.fromJson(Map<String, dynamic> json) => BookingPage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => BookingSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: _int(json['total']),
      );

  final List<BookingSummary> items;
  final int total;
}

/// الطرف التاني في الحجز. الهاتف null طول ما التواصل مقفول.
class BookingParty {
  const BookingParty({required this.id, required this.name, required this.phone});

  factory BookingParty.fromJson(Map<String, dynamic> json) => BookingParty(
        id: _text(json['id']),
        name: _text(json['name']),
        phone: json['phone'] as String?,
      );

  final String id;
  final String name;
  final String? phone;
}

class BookingEvent {
  const BookingEvent({
    required this.type,
    required this.actorRole,
    required this.actorName,
    required this.note,
    required this.createdAt,
  });

  factory BookingEvent.fromJson(Map<String, dynamic> json) => BookingEvent(
        type: BookingEventType.parse(json['type']),
        actorRole: _text(json['actorRole']),
        actorName: _text(json['actorName']),
        note: json['note'] as String?,
        createdAt: parseUtc(json['createdAt']),
      );

  final BookingEventType type;

  /// "Customer" أو "Worker".
  final String actorRole;
  final String actorName;
  final String? note;
  final DateTime? createdAt;

  bool get byCustomer => actorRole == 'Customer';
}

class BookingReview {
  const BookingReview({
    required this.id,
    required this.rating,
    required this.comment,
    required this.customerName,
    required this.createdAt,
    required this.editableUntil,
    required this.editDaysLeft,
  });

  factory BookingReview.fromJson(Map<String, dynamic> json) => BookingReview(
        id: _text(json['id']),
        rating: _int(json['rating']),
        comment: json['comment'] as String?,
        customerName: _text(json['customerName']),
        createdAt: parseUtc(json['createdAt']),
        editableUntil: parseUtc(json['editableUntil']),
        editDaysLeft: _int(json['editDaysLeft']),
      );

  final String id;
  final int rating;
  final String? comment;
  final String customerName;
  final DateTime? createdAt;

  /// آخر لحظة للتعديل (7 أيام من إرسال التقييم).
  final DateTime? editableUntil;

  /// الأيام المتبقية للتعديل (السيرفر هو اللي بيحسبها)، 0 لو المهلة خلصت.
  final int editDaysLeft;
}

/// صورة مشكلة مرفقة بطلب الخدمة. البايتات بتتحمّل بالتوكن من
/// GET /bookings/{id}/photos/{photoId} (مفيش روابط عامة للملفات).
class BookingPhoto {
  const BookingPhoto({
    required this.id,
    required this.name,
    required this.contentType,
    required this.sizeBytes,
  });

  factory BookingPhoto.fromJson(Map<String, dynamic> json) => BookingPhoto(
        id: _text(json['id']),
        name: _text(json['name']),
        contentType: _text(json['contentType']),
        sizeBytes: _int(json['sizeBytes']),
      );

  final String id;
  final String name;
  final String contentType;
  final int sizeBytes;

  /// نوع الصورة للعرض في العارض ("PNG" أو "JPG").
  String get formatLabel => contentType.toLowerCase().contains('png') ? 'PNG' : 'JPG';
}

/// تفاصيل الحجز كاملة (GET /bookings/{id}) ومعاها المسار الزمني والإجراءات المسموحة.
class BookingDetail {
  const BookingDetail({
    required this.id,
    required this.status,
    required this.viewerRole,
    required this.categoryNameAr,
    required this.categoryNameEn,
    required this.categoryIcon,
    required this.description,
    required this.areaNameAr,
    required this.areaNameEn,
    required this.address,
    required this.priceFrom,
    required this.requestedAt,
    required this.createdAt,
    required this.acceptedAt,
    required this.startedAt,
    required this.completedAt,
    required this.rejectReason,
    required this.cancelReason,
    required this.cancelledByRole,
    required this.cancelledByName,
    required this.contactLocked,
    required this.counterpart,
    required this.actions,
    required this.events,
    required this.review,
    required this.photos,
  });

  factory BookingDetail.fromJson(Map<String, dynamic> json) => BookingDetail(
        id: _text(json['id']),
        status: BookingStatus.parse(json['status']),
        viewerRole: _text(json['viewerRole']),
        categoryNameAr: _text(json['categoryNameAr']),
        categoryNameEn: _text(json['categoryNameEn']),
        categoryIcon: _text(json['categoryIcon']),
        description: _text(json['description']),
        areaNameAr: _text(json['areaNameAr']),
        areaNameEn: _text(json['areaNameEn']),
        address: json['address'] as String?,
        priceFrom: _int(json['priceFrom']),
        requestedAt: parseUtc(json['requestedAt']),
        createdAt: parseUtc(json['createdAt']),
        acceptedAt: parseUtc(json['acceptedAt']),
        startedAt: parseUtc(json['startedAt']),
        completedAt: parseUtc(json['completedAt']),
        rejectReason: json['rejectReason'] as String?,
        cancelReason: json['cancelReason'] as String?,
        cancelledByRole: json['cancelledByRole'] as String?,
        cancelledByName: json['cancelledByName'] as String?,
        contactLocked: json['contactLocked'] == true,
        counterpart: BookingParty.fromJson(
          (json['counterpart'] as Map<String, dynamic>?) ?? <String, dynamic>{},
        ),
        actions: (json['actions'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        events: (json['events'] as List<dynamic>? ?? [])
            .map((e) => BookingEvent.fromJson(e as Map<String, dynamic>))
            .toList(),
        review: json['review'] == null
            ? null
            : BookingReview.fromJson(json['review'] as Map<String, dynamic>),
        photos: (json['photos'] as List<dynamic>? ?? [])
            .map((e) => BookingPhoto.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  final String id;
  final BookingStatus status;

  /// "Customer" أو "Worker": الطرف اللي بيشوف الشاشة.
  final String viewerRole;
  final String categoryNameAr;
  final String categoryNameEn;
  final String categoryIcon;
  final String description;
  final String areaNameAr;
  final String areaNameEn;
  final String? address;
  final int priceFrom;
  final DateTime? requestedAt;
  final DateTime? createdAt;
  final DateTime? acceptedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String? rejectReason;
  final String? cancelReason;
  final String? cancelledByRole;
  final String? cancelledByName;
  final bool contactLocked;
  final BookingParty counterpart;
  final List<String> actions;
  final List<BookingEvent> events;
  final BookingReview? review;

  /// صور المشكلة اللي العميل رفقها (فاضية لو مفيش).
  final List<BookingPhoto> photos;

  bool get viewerIsWorker => viewerRole == 'Worker';

  bool can(String action) => actions.contains(action);

  String categoryName({required bool arabic}) =>
      arabic ? categoryNameAr : categoryNameEn;

  String areaName({required bool arabic}) => arabic ? areaNameAr : areaNameEn;

  /// الموعد اللي يتعرض بحسب الحالة: بدأ التنفيذ للجاري، وتاريخ التنفيذ للمكتمل.
  DateTime? get displayDate => switch (status) {
        BookingStatus.inProgress => startedAt ?? requestedAt,
        BookingStatus.completed => completedAt ?? requestedAt,
        _ => requestedAt,
      };
}
