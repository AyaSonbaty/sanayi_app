import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/providers.dart';
import '../domain/admin_category_models.dart';

/// إدارة التصنيفات للأدمن.
class AdminCategoryRepository {
  AdminCategoryRepository(this._api);

  final ApiClient _api;

  Future<List<AdminCategory>> list() async {
    final rows = await _api.getList('/admin/categories');
    return rows
        .map((e) => AdminCategory.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// الاسم الإنجليزي مش بنبعته: السيرفر بيخليه زي العربي للتصنيف الجديد.
  Future<AdminCategory> create({
    required String nameAr,
    required String iconName,
  }) async =>
      AdminCategory.fromJson(
        await _api.postJson('/admin/categories', data: {
          'nameAr': nameAr,
          'iconName': iconName,
        }),
      );

  /// أيقونة التصنيف الأساسي بيتجاهلها السيرفر.
  Future<AdminCategory> update(
    String id, {
    required String nameAr,
    required String iconName,
  }) async =>
      AdminCategory.fromJson(
        await _api.putJson('/admin/categories/$id', data: {
          'nameAr': nameAr,
          'iconName': iconName,
        }),
      );

  /// الـ API بيستخدم PATCH، والـ ApiClient مفيهوش دالة جاهزة ليه، فبننده dio بنفس الـ interceptors.
  Future<AdminCategory> setActive(String id, {required bool active}) async {
    try {
      final response = await _api.dio.patch<Map<String, dynamic>>(
        '/admin/categories/$id/active',
        data: {'isActive': active},
      );
      return AdminCategory.fromJson(response.data ?? <String, dynamic>{});
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final adminCategoryRepositoryProvider = Provider<AdminCategoryRepository>(
  (ref) => AdminCategoryRepository(ref.watch(apiClientProvider)),
);
