import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/application/load_notifier.dart';
import '../data/admin_category_repository.dart';
import '../domain/admin_category_models.dart';

/// كل التصنيفات (النشط والمعطّل) لشاشة الأدمن.
class AdminCategoriesNotifier extends LoadNotifier<List<AdminCategory>> {
  @override
  Future<List<AdminCategory>> fetch() =>
      ref.read(adminCategoryRepositoryProvider).list();

  /// تصنيف اتضاف أو اتعدّل: نحطه في مكانه من غير ما نحمّل القايمة من الأول.
  void apply(AdminCategory category) {
    final current = [...?state.data];
    final index = current.indexWhere((c) => c.id == category.id);
    if (index < 0) {
      current.add(category);
    } else {
      current[index] = category;
    }
    current.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    setData(current);
  }
}

final adminCategoriesProvider =
    NotifierProvider<AdminCategoriesNotifier, Load<List<AdminCategory>>>(
  AdminCategoriesNotifier.new,
);
