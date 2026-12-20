import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../domain/discovery_models.dart';

/// البحث عن الصنايعية والملف العام والتقييمات (للعميل بس).
class DiscoveryRepository {
  DiscoveryRepository(this._api);

  final ApiClient _api;

  Future<WorkerPage> search({
    required WorkerFilter filter,
    required int page,
    required int pageSize,
  }) async {
    // القيم الفاضية ما بتتبعتش خالص.
    final query = <String, dynamic>{
      'sort': filter.sort.apiName,
      'page': page,
      'pageSize': pageSize,
    };
    if (filter.categoryId != null) query['categoryId'] = filter.categoryId;
    if (filter.areaId != null) query['areaId'] = filter.areaId;
    if (filter.minRating != null) query['minRating'] = filter.minRating;
    final text = filter.query?.trim() ?? '';
    if (text.isNotEmpty) query['q'] = text;

    return WorkerPage.fromJson(await _api.getJson('/workers', query: query));
  }

  /// صورة الصنايعي (بالتوكن). بترمي ApiException لو مفيش صورة.
  Future<Uint8List> getWorkerPhoto(String id) => _api.getBytes('/workers/$id/photo');

  Future<WorkerPublicProfile> getWorker(String id) async =>
      WorkerPublicProfile.fromJson(await _api.getJson('/workers/$id'));

  Future<ReviewPage> getReviews(
    String id, {
    required int page,
    required int pageSize,
  }) async =>
      ReviewPage.fromJson(
        await _api.getJson(
          '/workers/$id/reviews',
          query: {'page': page, 'pageSize': pageSize},
        ),
      );
}

final discoveryRepositoryProvider = Provider<DiscoveryRepository>(
  (ref) => DiscoveryRepository(ref.watch(apiClientProvider)),
);
