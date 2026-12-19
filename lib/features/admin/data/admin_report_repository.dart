import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../domain/admin_report_models.dart';

/// بلاغات المشاكل وإيقاف الحسابات (للأدمن بس).
class AdminReportRepository {
  AdminReportRepository(this._api);

  final ApiClient _api;

  Future<AdminReportPage> list({required int page, required int pageSize}) async =>
      AdminReportPage.fromJson(
        await _api.getJson(
          '/admin/reports',
          query: {'page': page, 'pageSize': pageSize},
        ),
      );

  /// الحساب يتقفل عن الدخول وتتقفل جلساته، والصنايعي بيختفي من البحث.
  Future<void> suspend(String userId) =>
      _api.postNoContent('/admin/users/$userId/suspend');

  Future<void> reactivate(String userId) =>
      _api.postNoContent('/admin/users/$userId/reactivate');
}

final adminReportRepositoryProvider = Provider<AdminReportRepository>(
  (ref) => AdminReportRepository(ref.watch(apiClientProvider)),
);
