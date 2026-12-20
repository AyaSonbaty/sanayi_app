import '../../worker/domain/worker_models.dart';

class LocalizedName {
  const LocalizedName({required this.ar, required this.en});

  factory LocalizedName.fromJson(Map<String, dynamic> json) => LocalizedName(
        ar: (json['ar'] ?? '').toString(),
        en: (json['en'] ?? '').toString(),
      );

  final String ar;
  final String en;

  String of({required bool arabic}) => arabic ? ar : en;
}

List<LocalizedName> _names(Object? raw) => (raw as List<dynamic>? ?? [])
    .map((e) => LocalizedName.fromJson(e as Map<String, dynamic>))
    .toList();

/// سطر في طابور التوثيق.
class AdminQueueItem {
  const AdminQueueItem({
    required this.workerId,
    required this.displayName,
    required this.status,
    required this.categories,
    required this.areas,
    required this.submittedAt,
    required this.reviewedAt,
  });

  factory AdminQueueItem.fromJson(Map<String, dynamic> json) => AdminQueueItem(
        workerId: json['workerId'].toString(),
        displayName: (json['displayName'] ?? '').toString(),
        status: VerificationStatus.parse(json['status']),
        categories: _names(json['categories']),
        areas: _names(json['areas']),
        submittedAt: parseServerDate(json['submittedAt']),
        reviewedAt: parseServerDate(json['reviewedAt']),
      );

  final String workerId;
  final String displayName;
  final VerificationStatus status;
  final List<LocalizedName> categories;
  final List<LocalizedName> areas;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;

  /// "سباكة، كهرباء · دمياط الجديدة" (أول منطقة بس، و+n لو فيه غيرها).
  String summary({required bool arabic}) {
    final cats = categories.map((c) => c.of(arabic: arabic)).join('، ');
    if (areas.isEmpty) return cats;
    final firstArea = areas.first.of(arabic: arabic);
    final more = areas.length > 1 ? ' +${areas.length - 1}' : '';
    return '$cats · $firstArea$more';
  }
}

class AdminQueuePage {
  const AdminQueuePage({required this.items, required this.total});

  factory AdminQueuePage.fromJson(Map<String, dynamic> json) => AdminQueuePage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => AdminQueueItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (json['total'] as num?)?.toInt() ?? 0,
      );

  final List<AdminQueueItem> items;
  final int total;
}

class AdminDashboard {
  const AdminDashboard({
    required this.pendingCount,
    required this.approvedWorkers,
    required this.activeCategories,
    required this.bookingsThisMonth,
    required this.pending,
  });

  factory AdminDashboard.fromJson(Map<String, dynamic> json) => AdminDashboard(
        pendingCount: (json['pendingCount'] as num?)?.toInt() ?? 0,
        approvedWorkers: (json['approvedWorkers'] as num?)?.toInt() ?? 0,
        activeCategories: (json['activeCategories'] as num?)?.toInt() ?? 0,
        bookingsThisMonth: (json['bookingsThisMonth'] as num?)?.toInt() ?? 0,
        pending: (json['pending'] as List<dynamic>? ?? [])
            .map((e) => AdminQueueItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  final int pendingCount;
  final int approvedWorkers;
  final int activeCategories;
  final int bookingsThisMonth;
  final List<AdminQueueItem> pending;
}

/// ملف صنايعي كما يراجعه الأدمن.
class AdminWorkerFile {
  const AdminWorkerFile({
    required this.workerId,
    required this.displayName,
    required this.bio,
    required this.yearsExperience,
    required this.priceFrom,
    required this.status,
    required this.categories,
    required this.areas,
    required this.submittedAt,
    required this.reviewedAt,
    required this.adminNote,
    required this.rejectionReason,
    required this.documents,
    this.hasPhoto = false,
  });

  factory AdminWorkerFile.fromJson(Map<String, dynamic> json) =>
      AdminWorkerFile(
        workerId: json['workerId'].toString(),
        displayName: (json['displayName'] ?? '').toString(),
        bio: json['bio'] as String?,
        yearsExperience: (json['yearsExperience'] as num?)?.toInt() ?? 0,
        priceFrom: (json['priceFrom'] as num?)?.toInt() ?? 0,
        status: VerificationStatus.parse(json['status']),
        categories: _names(json['categories']),
        areas: _names(json['areas']),
        submittedAt: parseServerDate(json['submittedAt']),
        reviewedAt: parseServerDate(json['reviewedAt']),
        adminNote: json['adminNote'] as String?,
        rejectionReason: json['rejectionReason'] as String?,
        documents: (json['documents'] as List<dynamic>? ?? [])
            .map((e) => WorkerDocument.fromJson(e as Map<String, dynamic>))
            .toList(),
        hasPhoto: json['hasPhoto'] as bool? ?? false,
      );

  final String workerId;
  final String displayName;
  final String? bio;
  final int yearsExperience;
  final int priceFrom;
  final VerificationStatus status;
  final List<LocalizedName> categories;
  final List<LocalizedName> areas;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;
  final String? adminNote;
  final String? rejectionReason;
  final List<WorkerDocument> documents;
  final bool hasPhoto;
}
