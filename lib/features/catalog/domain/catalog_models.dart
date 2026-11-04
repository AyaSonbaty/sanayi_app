/// تصنيف (سباكة، كهرباء...). الاسم بيتاخد حسب لغة التطبيق.
class CatalogCategory {
  const CatalogCategory({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.iconName,
  });

  factory CatalogCategory.fromJson(Map<String, dynamic> json) =>
      CatalogCategory(
        id: json['id'].toString(),
        nameAr: (json['nameAr'] ?? '').toString(),
        nameEn: (json['nameEn'] ?? '').toString(),
        iconName: (json['iconName'] ?? '').toString(),
      );

  final String id;
  final String nameAr;
  final String nameEn;
  final String iconName;

  String name({required bool arabic}) => arabic ? nameAr : nameEn;
}

/// منطقة خدمة.
class CatalogArea {
  const CatalogArea({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory CatalogArea.fromJson(Map<String, dynamic> json) => CatalogArea(
        id: json['id'].toString(),
        nameAr: (json['nameAr'] ?? '').toString(),
        nameEn: (json['nameEn'] ?? '').toString(),
      );

  final String id;
  final String nameAr;
  final String nameEn;

  String name({required bool arabic}) => arabic ? nameAr : nameEn;
}

class Catalog {
  const Catalog({required this.categories, required this.areas});

  final List<CatalogCategory> categories;
  final List<CatalogArea> areas;

  CatalogCategory? categoryById(String id) {
    for (final c in categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  CatalogArea? areaById(String id) {
    for (final a in areas) {
      if (a.id == id) return a;
    }
    return null;
  }
}
