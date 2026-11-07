/// تصنيف كما يشوفه الأدمن (فيه المعطّل كمان).
class AdminCategory {
  const AdminCategory({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.iconName,
    required this.isBase,
    required this.isActive,
    required this.sortOrder,
  });

  factory AdminCategory.fromJson(Map<String, dynamic> json) => AdminCategory(
        id: (json['id'] ?? '').toString(),
        nameAr: (json['nameAr'] ?? '').toString(),
        nameEn: (json['nameEn'] ?? '').toString(),
        iconName: (json['iconName'] ?? '').toString(),
        isBase: json['isBase'] == true,
        isActive: json['isActive'] != false,
        sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      );

  final String id;
  final String nameAr;
  final String nameEn;
  final String iconName;

  /// أساسي: أيقونته ثابتة ومش بتتغيّر.
  final bool isBase;
  final bool isActive;
  final int sortOrder;

  String name({required bool arabic}) =>
      arabic || nameEn.trim().isEmpty ? nameAr : nameEn;
}
