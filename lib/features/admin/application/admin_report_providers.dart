import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/application/paged_notifier.dart';
import '../data/admin_report_repository.dart';
import '../domain/admin_report_models.dart';

/// قايمة البلاغات (الأحدث أولًا) بصفحات.
class AdminReportsNotifier extends PagedNotifier<AdminReport> {
  @override
  String idOf(AdminReport item) => item.id;

  @override
  Future<PageResult<AdminReport>> fetchPage(int page, int pageSize) async {
    final result = await ref
        .read(adminReportRepositoryProvider)
        .list(page: page, pageSize: pageSize);
    return PageResult(items: result.items, total: result.total);
  }
}

final adminReportsProvider =
    NotifierProvider<AdminReportsNotifier, PagedState<AdminReport>>(
  AdminReportsNotifier.new,
);
