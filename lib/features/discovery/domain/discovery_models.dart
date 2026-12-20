import '../../../core/format/cairo_time.dart';

String _text(Object? value) => (value ?? '').toString();

int _int(Object? value) => (value as num?)?.toInt() ?? 0;

/// تخصص مرتبط بصنايعي أو حجز (اسم وأيقونة).
class CategoryRef {
  const CategoryRef({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.iconName,
  });

  factory CategoryRef.fromJson(Map<String, dynamic> json) => CategoryRef(
        id: _text(json['id']),
        nameAr: _text(json['nameAr']),
        nameEn: _text(json['nameEn']),
        iconName: _text(json['iconName']),
      );

  final String id;
  final String nameAr;
  final String nameEn;
  final String iconName;

  String name({required bool arabic}) => arabic ? nameAr : nameEn;
}

class AreaRef {
  const AreaRef({required this.id, required this.nameAr, required this.nameEn});

  factory AreaRef.fromJson(Map<String, dynamic> json) => AreaRef(
        id: _text(json['id']),
        nameAr: _text(json['nameAr']),
        nameEn: _text(json['nameEn']),
      );

  final String id;
  final String nameAr;
  final String nameEn;

  String name({required bool arabic}) => arabic ? nameAr : nameEn;
}

List<CategoryRef> _categories(Object? raw) => (raw as List<dynamic>? ?? [])
    .map((e) => CategoryRef.fromJson(e as Map<String, dynamic>))
    .toList();

List<AreaRef> _areas(Object? raw) => (raw as List<dynamic>? ?? [])
    .map((e) => AreaRef.fromJson(e as Map<String, dynamic>))
    .toList();

/// صنايعي في نتايج البحث أو الرئيسية. كلهم موثّقين (السيرفر بيخفي غير الموثّق).
class WorkerSummary {
  const WorkerSummary({
    required this.id,
    required this.displayName,
    required this.categories,
    required this.areas,
    required this.ratingAvg,
    required this.ratingCount,
    required this.priceFrom,
    required this.yearsExperience,
    this.hasPhoto = false,
  });

  factory WorkerSummary.fromJson(Map<String, dynamic> json) => WorkerSummary(
        id: _text(json['id']),
        displayName: _text(json['displayName']),
        categories: _categories(json['categories']),
        areas: _areas(json['areas']),
        ratingAvg: (json['ratingAvg'] as num?)?.toDouble() ?? 0,
        ratingCount: _int(json['ratingCount']),
        priceFrom: _int(json['priceFrom']),
        yearsExperience: _int(json['yearsExperience']),
        hasPhoto: json['hasPhoto'] as bool? ?? false,
      );

  final String id;
  final String displayName;
  final List<CategoryRef> categories;
  final List<AreaRef> areas;
  final double ratingAvg;
  final int ratingCount;
  final int priceFrom;
  final int yearsExperience;

  /// الصنايعي رفع صورة شخصية (الصورة نفسها بتتحمّل من `/workers/{id}/photo`).
  final bool hasPhoto;

  /// "سباكة، صيانة أجهزة".
  String categoriesLabel({required bool arabic}) =>
      categories.map((c) => c.name(arabic: arabic)).join('، ');
}

class WorkerPage {
  const WorkerPage({required this.items, required this.total});

  factory WorkerPage.fromJson(Map<String, dynamic> json) => WorkerPage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => WorkerSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: _int(json['total']),
      );

  final List<WorkerSummary> items;
  final int total;
}

/// تقييم واحد من عميل (اسم العميل مختصر: «أحمد ج.»).
class WorkerReview {
  const WorkerReview({
    required this.id,
    required this.rating,
    required this.comment,
    required this.customerName,
    required this.createdAt,
  });

  factory WorkerReview.fromJson(Map<String, dynamic> json) => WorkerReview(
        id: _text(json['id']),
        rating: _int(json['rating']),
        comment: json['comment'] as String?,
        customerName: _text(json['customerName']),
        createdAt: parseUtc(json['createdAt']),
      );

  final String id;
  final int rating;
  final String? comment;
  final String customerName;
  final DateTime? createdAt;
}

class ReviewPage {
  const ReviewPage({required this.items, required this.total});

  factory ReviewPage.fromJson(Map<String, dynamic> json) => ReviewPage(
        items: (json['items'] as List<dynamic>? ?? [])
            .map((e) => WorkerReview.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: _int(json['total']),
      );

  final List<WorkerReview> items;
  final int total;
}

/// الملف العام للصنايعي (من غير هاتف أو عنوان).
class WorkerPublicProfile {
  const WorkerPublicProfile({
    required this.id,
    required this.displayName,
    required this.bio,
    required this.yearsExperience,
    required this.priceFrom,
    required this.ratingAvg,
    required this.ratingCount,
    required this.categories,
    required this.areas,
    required this.recentReviews,
    this.hasPhoto = false,
  });

  factory WorkerPublicProfile.fromJson(Map<String, dynamic> json) =>
      WorkerPublicProfile(
        id: _text(json['id']),
        displayName: _text(json['displayName']),
        bio: json['bio'] as String?,
        yearsExperience: _int(json['yearsExperience']),
        priceFrom: _int(json['priceFrom']),
        ratingAvg: (json['ratingAvg'] as num?)?.toDouble() ?? 0,
        ratingCount: _int(json['ratingCount']),
        categories: _categories(json['categories']),
        areas: _areas(json['areas']),
        recentReviews: (json['recentReviews'] as List<dynamic>? ?? [])
            .map((e) => WorkerReview.fromJson(e as Map<String, dynamic>))
            .toList(),
        hasPhoto: json['hasPhoto'] as bool? ?? false,
      );

  final String id;
  final String displayName;
  final String? bio;
  final int yearsExperience;
  final int priceFrom;
  final double ratingAvg;
  final int ratingCount;
  final List<CategoryRef> categories;
  final List<AreaRef> areas;
  final List<WorkerReview> recentReviews;
  final bool hasPhoto;
}

enum WorkerSort {
  rating('rating'),
  priceFrom('priceFrom'),
  name('name');

  const WorkerSort(this.apiName);

  final String apiName;
}

/// فلاتر البحث. null = من غير فلتر.
class WorkerFilter {
  const WorkerFilter({
    this.categoryId,
    this.areaId,
    this.minRating,
    this.query,
    this.sort = WorkerSort.rating,
  });

  final String? categoryId;
  final String? areaId;

  /// 3 أو 4 (أو null لأي تقييم).
  final int? minRating;
  final String? query;
  final WorkerSort sort;

  /// فيه فلتر مختار غير الترتيب الافتراضي (علشان نظهر «مسح الفلاتر»).
  bool get isFiltered =>
      categoryId != null ||
      areaId != null ||
      minRating != null ||
      (query != null && query!.isNotEmpty);

  WorkerFilter copyWith({
    String? categoryId,
    String? areaId,
    int? minRating,
    String? query,
    WorkerSort? sort,
    bool clearCategory = false,
    bool clearArea = false,
    bool clearMinRating = false,
    bool clearQuery = false,
  }) =>
      WorkerFilter(
        categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
        areaId: clearArea ? null : (areaId ?? this.areaId),
        minRating: clearMinRating ? null : (minRating ?? this.minRating),
        query: clearQuery ? null : (query ?? this.query),
        sort: sort ?? this.sort,
      );
}
