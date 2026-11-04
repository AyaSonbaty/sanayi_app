/// حالة توثيق ملف الصنايعي. الأسماء عند الـ API بحرف كبير في الأول (UnderReview...).
enum VerificationStatus {
  draft,
  underReview,
  approved,
  needsCorrection,
  rejected;

  String get apiName => name[0].toUpperCase() + name.substring(1);

  static VerificationStatus parse(Object? value) {
    final text = (value ?? '').toString().toLowerCase();
    for (final status in values) {
      if (status.name.toLowerCase() == text) return status;
    }
    return VerificationStatus.draft;
  }
}

enum DocumentType {
  idFront,
  idBack,
  proof;

  String get apiName => name[0].toUpperCase() + name.substring(1);

  static DocumentType parse(Object? value) {
    final text = (value ?? '').toString().toLowerCase();
    for (final type in values) {
      if (type.name.toLowerCase() == text) return type;
    }
    return DocumentType.proof;
  }
}

enum DocumentStatus {
  pending,
  accepted,
  needsResubmit;

  static DocumentStatus parse(Object? value) {
    final text = (value ?? '').toString().toLowerCase();
    for (final status in values) {
      if (status.name.toLowerCase() == text) return status;
    }
    return DocumentStatus.pending;
  }
}

/// السيرفر بيرجّع التواريخ UTC. لو الـ "Z" ناقصة بنضيفها علشان ما تتفسرش بتوقيت الجهاز.
DateTime? parseServerDate(Object? value) {
  if (value is! String || value.isEmpty) return null;
  final hasZone =
      value.endsWith('Z') || RegExp(r'[+-]\d\d:\d\d$').hasMatch(value);
  return DateTime.parse(hasZone ? value : '${value}Z').toLocal();
}

class WorkerDocument {
  const WorkerDocument({
    required this.id,
    required this.type,
    required this.originalName,
    required this.contentType,
    required this.sizeBytes,
    required this.status,
    required this.note,
    required this.uploadedAt,
  });

  factory WorkerDocument.fromJson(Map<String, dynamic> json) => WorkerDocument(
        id: json['id'].toString(),
        type: DocumentType.parse(json['type']),
        originalName: (json['originalName'] ?? '').toString(),
        contentType: (json['contentType'] ?? '').toString(),
        sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
        status: DocumentStatus.parse(json['status']),
        note: json['note'] as String?,
        uploadedAt: parseServerDate(json['uploadedAt']),
      );

  final String id;
  final DocumentType type;
  final String originalName;
  final String contentType;
  final int sizeBytes;
  final DocumentStatus status;
  final String? note;
  final DateTime? uploadedAt;

  bool get isImage => contentType.startsWith('image/');

  /// JPG / PNG / PDF للعرض.
  String get formatLabel {
    if (contentType == 'image/jpeg') return 'JPG';
    if (contentType == 'image/png') return 'PNG';
    if (contentType == 'application/pdf') return 'PDF';
    return contentType;
  }
}

List<WorkerDocument> _documents(Object? raw) => (raw as List<dynamic>? ?? [])
    .map((e) => WorkerDocument.fromJson(e as Map<String, dynamic>))
    .toList();

/// أنواع الوثائق بترتيب العرض.
const documentOrder = [DocumentType.idFront, DocumentType.idBack, DocumentType.proof];

WorkerDocument? documentOfType(List<WorkerDocument> docs, DocumentType type) {
  for (final d in docs) {
    if (d.type == type) return d;
  }
  return null;
}

/// ملف الصنايعي (GET /worker/profile).
class WorkerProfile {
  const WorkerProfile({
    required this.displayName,
    required this.bio,
    required this.yearsExperience,
    required this.priceFrom,
    required this.phone,
    required this.categoryIds,
    required this.areaIds,
    required this.status,
    required this.hasPhoto,
    required this.submittedAt,
    required this.reviewedAt,
    required this.adminNote,
    required this.rejectionReason,
    required this.documents,
  });

  factory WorkerProfile.fromJson(Map<String, dynamic> json) => WorkerProfile(
        displayName: (json['displayName'] ?? '').toString(),
        bio: json['bio'] as String?,
        yearsExperience: (json['yearsExperience'] as num?)?.toInt() ?? 0,
        priceFrom: (json['priceFrom'] as num?)?.toInt() ?? 0,
        phone: json['phone'] as String?,
        categoryIds: (json['categoryIds'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        areaIds: (json['areaIds'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        status: VerificationStatus.parse(json['verificationStatus']),
        hasPhoto: json['hasPhoto'] == true,
        submittedAt: parseServerDate(json['submittedAt']),
        reviewedAt: parseServerDate(json['reviewedAt']),
        adminNote: json['adminNote'] as String?,
        rejectionReason: json['rejectionReason'] as String?,
        documents: _documents(json['documents']),
      );

  final String displayName;
  final String? bio;
  final int yearsExperience;
  final int priceFrom;
  final String? phone;
  final List<String> categoryIds;
  final List<String> areaIds;
  final VerificationStatus status;
  final bool hasPhoto;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;
  final String? adminNote;
  final String? rejectionReason;
  final List<WorkerDocument> documents;

  WorkerProfile copyWith({bool? hasPhoto, List<WorkerDocument>? documents}) =>
      WorkerProfile(
        displayName: displayName,
        bio: bio,
        yearsExperience: yearsExperience,
        priceFrom: priceFrom,
        phone: phone,
        categoryIds: categoryIds,
        areaIds: areaIds,
        status: status,
        hasPhoto: hasPhoto ?? this.hasPhoto,
        submittedAt: submittedAt,
        reviewedAt: reviewedAt,
        adminNote: adminNote,
        rejectionReason: rejectionReason,
        documents: documents ?? this.documents,
      );
}

/// شاشة حالة التوثيق (GET /worker/verification).
class WorkerVerification {
  const WorkerVerification({
    required this.status,
    required this.submittedAt,
    required this.reviewedAt,
    required this.updatedAt,
    required this.adminNote,
    required this.rejectionReason,
    required this.documents,
    required this.missing,
  });

  factory WorkerVerification.fromJson(Map<String, dynamic> json) =>
      WorkerVerification(
        status: VerificationStatus.parse(json['status']),
        submittedAt: parseServerDate(json['submittedAt']),
        reviewedAt: parseServerDate(json['reviewedAt']),
        updatedAt: parseServerDate(json['updatedAt']),
        adminNote: json['adminNote'] as String?,
        rejectionReason: json['rejectionReason'] as String?,
        documents: _documents(json['documents']),
        missing: (json['missing'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
      );

  final VerificationStatus status;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;
  final DateTime? updatedAt;
  final String? adminNote;
  final String? rejectionReason;
  final List<WorkerDocument> documents;
  final List<String> missing;

  WorkerVerification withDocuments(List<WorkerDocument> docs) =>
      WorkerVerification(
        status: status,
        submittedAt: submittedAt,
        reviewedAt: reviewedAt,
        updatedAt: updatedAt,
        adminNote: adminNote,
        rejectionReason: rejectionReason,
        documents: docs,
        missing: missing,
      );

  /// فيه وثيقة لسه الأدمن طالب إعادة رفعها.
  bool get hasFlaggedDocuments =>
      documents.any((d) => d.status == DocumentStatus.needsResubmit);
}

/// لوحة الصنايعي (GET /worker/dashboard).
class WorkerDashboard {
  const WorkerDashboard({
    required this.displayName,
    required this.status,
    required this.newRequests,
    required this.acceptedRequests,
    required this.inProgressRequests,
    required this.completedRequests,
  });

  factory WorkerDashboard.fromJson(Map<String, dynamic> json) =>
      WorkerDashboard(
        displayName: (json['displayName'] ?? '').toString(),
        status: VerificationStatus.parse(json['verificationStatus']),
        newRequests: (json['newRequests'] as num?)?.toInt() ?? 0,
        acceptedRequests: (json['acceptedRequests'] as num?)?.toInt() ?? 0,
        inProgressRequests: (json['inProgressRequests'] as num?)?.toInt() ?? 0,
        completedRequests: (json['completedRequests'] as num?)?.toInt() ?? 0,
      );

  final String displayName;
  final VerificationStatus status;
  final int newRequests;
  final int acceptedRequests;
  final int inProgressRequests;
  final int completedRequests;
}
