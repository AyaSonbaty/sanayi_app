import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/providers.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/session/session_store.dart';
import '../domain/admin_models.dart';

class AdminRepository {
  AdminRepository(this._api, this._session);

  final ApiClient _api;
  final SessionStore _session;

  /// دخول الأدمن: POST /auth/admin-login. لو نجح بنحفظ الجلسة، والراوتر بيوديه للوحة لوحده.
  Future<void> login({required String email, required String password}) async {
    final json = await _api.postJson(
      '/auth/admin-login',
      data: {'email': email.trim().toLowerCase(), 'password': password},
    );
    await _session.save(AuthSession.fromJson(json));
  }

  Future<AdminDashboard> getDashboard() async =>
      AdminDashboard.fromJson(await _api.getJson('/admin/dashboard'));

  /// [status]: UnderReview أو NeedsCorrection أو Reviewed.
  Future<AdminQueuePage> getQueue({
    required String status,
    String? query,
    int page = 1,
    int pageSize = 50,
  }) async {
    final trimmed = query?.trim();
    return AdminQueuePage.fromJson(
      await _api.getJson(
        '/admin/verification',
        query: {
          'status': status,
          if (trimmed != null && trimmed.isNotEmpty) 'q': trimmed,
          'page': page,
          'pageSize': pageSize,
        },
      ),
    );
  }

  Future<AdminWorkerFile> getFile(String workerId) async =>
      AdminWorkerFile.fromJson(
        await _api.getJson('/admin/verification/$workerId'),
      );

  Future<Uint8List> getPhotoBytes(String workerId) =>
      _api.getBytes('/admin/verification/$workerId/photo');

  Future<Uint8List> getDocumentBytes(String workerId, String documentId) =>
      _api.getBytes('/admin/verification/$workerId/documents/$documentId');

  Future<void> approve(String workerId) =>
      _api.postJson('/admin/verification/$workerId/approve');

  /// [documentIds] الوثائق المطلوب إعادة رفعها، و[note] الملاحظة اللي توصل للصنايعي.
  Future<void> requestCorrection(
    String workerId, {
    required String note,
    required List<String> documentIds,
  }) =>
      _api.postJson(
        '/admin/verification/$workerId/request-correction',
        data: {
          'note': note,
          'documents': [
            for (final id in documentIds) {'id': id},
          ],
        },
      );

  Future<void> reject(String workerId, {required String reason}) =>
      _api.postJson(
        '/admin/verification/$workerId/reject',
        data: {'reason': reason},
      );
}

final adminRepositoryProvider = Provider<AdminRepository>(
  (ref) => AdminRepository(
    ref.watch(apiClientProvider),
    ref.watch(sessionStoreProvider),
  ),
);
