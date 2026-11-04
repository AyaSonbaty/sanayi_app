import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../domain/worker_models.dart';

/// كل مكالمات الصنايعي للـ API. الشاشات ما بتكلّمش dio مباشرة.
class WorkerRepository {
  WorkerRepository(this._api);

  final ApiClient _api;

  // ------------------------------------------------------------------ الملف

  Future<WorkerProfile> getProfile() async =>
      WorkerProfile.fromJson(await _api.getJson('/worker/profile'));

  Future<WorkerProfile> updateProfile({
    required String displayName,
    required String? bio,
    required int yearsExperience,
    required int priceFrom,
    required String phone,
  }) async =>
      WorkerProfile.fromJson(
        await _api.putJson(
          '/worker/profile',
          data: {
            'displayName': displayName,
            'bio': bio,
            'yearsExperience': yearsExperience,
            'priceFrom': priceFrom,
            'phone': phone,
          },
        ),
      );

  Future<WorkerProfile> setCategories(List<String> ids) async =>
      WorkerProfile.fromJson(
        await _api.putJson('/worker/categories', data: {'categoryIds': ids}),
      );

  Future<WorkerProfile> setAreas(List<String> ids) async =>
      WorkerProfile.fromJson(
        await _api.putJson('/worker/areas', data: {'areaIds': ids}),
      );

  // ----------------------------------------------------------------- الصورة

  Future<void> uploadPhoto(String name, Uint8List bytes) async {
    await _api.postMultipart(
      '/worker/photo',
      () => FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: name),
      }),
    );
  }

  Future<Uint8List> getPhotoBytes() => _api.getBytes('/worker/photo');

  // ---------------------------------------------------------------- الوثائق

  Future<WorkerDocument> uploadDocument({
    required DocumentType type,
    required String name,
    required Uint8List bytes,
    void Function(int sent, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final json = await _api.postMultipart(
      '/worker/documents',
      () => FormData.fromMap({
        'type': type.apiName,
        'file': MultipartFile.fromBytes(bytes, filename: name),
      }),
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
    return WorkerDocument.fromJson(json);
  }

  Future<void> deleteDocument(String id) => _api.delete('/worker/documents/$id');

  Future<Uint8List> getDocumentBytes(String id) =>
      _api.getBytes('/worker/documents/$id/file');

  // --------------------------------------------------------------- التوثيق

  Future<WorkerVerification> getVerification() async =>
      WorkerVerification.fromJson(await _api.getJson('/worker/verification'));

  Future<WorkerVerification> submit() async => WorkerVerification.fromJson(
        await _api.postJson('/worker/verification/submit'),
      );

  Future<WorkerVerification> resubmit() async => WorkerVerification.fromJson(
        await _api.postJson('/worker/verification/resubmit'),
      );

  Future<WorkerDashboard> getDashboard() async =>
      WorkerDashboard.fromJson(await _api.getJson('/worker/dashboard'));
}

final workerRepositoryProvider = Provider<WorkerRepository>(
  (ref) => WorkerRepository(ref.watch(apiClientProvider)),
);
