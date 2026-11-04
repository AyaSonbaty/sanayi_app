import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../../shared/application/load_notifier.dart';
import '../domain/catalog_models.dart';

class CatalogRepository {
  CatalogRepository(this._api);

  final ApiClient _api;

  Future<Catalog> load() async {
    final categories = await _api.getList('/categories');
    final areas = await _api.getList('/areas');

    return Catalog(
      categories: categories
          .map((e) => CatalogCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      areas: areas
          .map((e) => CatalogArea.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepository(ref.watch(apiClientProvider)),
);

class CatalogNotifier extends LoadNotifier<Catalog> {
  @override
  Future<Catalog> fetch() => ref.read(catalogRepositoryProvider).load();
}

/// التصنيفات والمناطق (بتتحمّل مرة وتتشارك بين خطوات التسجيل وشاشات الأدمن).
final catalogProvider =
    NotifierProvider<CatalogNotifier, Load<Catalog>>(CatalogNotifier.new);
