import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/application/load_notifier.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';

/// لوحة الأدمن. الشريط السفلي بيقرا منها عدد الملفات المنتظرة (الدايرة على «التوثيق»).
class AdminDashboardNotifier extends LoadNotifier<AdminDashboard> {
  @override
  Future<AdminDashboard> fetch() =>
      ref.read(adminRepositoryProvider).getDashboard();
}

final adminDashboardProvider =
    NotifierProvider<AdminDashboardNotifier, Load<AdminDashboard>>(
  AdminDashboardNotifier.new,
);
