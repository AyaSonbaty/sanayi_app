import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../session/auth_models.dart';
import '../session/session_store.dart';
import 'api_exception.dart';

enum _RefreshResult { refreshed, rejected, unavailable }

/// المستخدم ضغط «إلغاء» أثناء الرفع. مش خطأ، فمش بيتحوّل لـ [ApiException].
class UploadCancelled implements Exception {
  const UploadCancelled();
}

/// الباب الوحيد للـ API.
/// - بيضيف التوكن لكل طلب محتاجه.
/// - لو السيرفر رد 401 بيجدد التوكن مرة واحدة (كل الطلبات المنتظرة بتتشارك نفس التجديد) ويعيد الطلب.
///   ولو السيرفر رفض الـ refresh token بيمسح الجلسة (تسجيل خروج).
/// - أي فشل بيتحوّل لـ [ApiException].
class ApiClient {
  ApiClient(this._session, {String? baseUrl})
      : dio = Dio(
          BaseOptions(
            baseUrl: baseUrl ?? '${AppConfig.apiBaseUrl}${AppConfig.apiPrefix}',
            connectTimeout: AppConfig.connectTimeout,
            receiveTimeout: AppConfig.receiveTimeout,
            contentType: Headers.jsonContentType,
            headers: {'Accept': 'application/json'},
          ),
        ) {
    // بيستخدم لتجديد التوكن بس. من غير interceptors، فمستحيل تجديد فاشل يستدعي تجديد تاني.
    _plain = Dio(dio.options.copyWith());
    dio.interceptors.add(
      InterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  final Dio dio;
  final SessionStore _session;
  late final Dio _plain;
  Future<_RefreshResult>? _refreshing;

  // ---------------------------------------------------------------- الطلبات

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, dynamic>? query,
  }) =>
      _json(() => dio.get<Map<String, dynamic>>(path, queryParameters: query));

  /// للـ endpoints اللي بترد بقايمة JSON (التصنيفات والمناطق).
  Future<List<dynamic>> getList(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final response =
          await dio.get<List<dynamic>>(path, queryParameters: query);
      return response.data ?? const <dynamic>[];
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<Map<String, dynamic>> postJson(String path, {Object? data}) =>
      _json(() => dio.post<Map<String, dynamic>>(path, data: data));

  Future<Map<String, dynamic>> putJson(String path, {Object? data}) =>
      _json(() => dio.put<Map<String, dynamic>>(path, data: data));

  /// للـ endpoints اللي بترد 204 من غير محتوى.
  Future<void> postNoContent(String path, {Object? data}) async {
    try {
      await dio.post<void>(path, data: data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> delete(String path) async {
    try {
      await dio.delete<void>(path);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// تنزيل ملف (صورة أو PDF) بالتوكن. الـ API بيرد بالملف نفسه مش JSON.
  Future<Uint8List> getBytes(String path) async {
    try {
      final response = await dio.get<List<int>>(
        path,
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(response.data ?? const <int>[]);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// رفع ملف (multipart).
  /// [buildForm] بتتنده مرة لكل محاولة: الـ FormData بتتقفل بعد أول إرسال، فلو التوكن خلص
  /// واتجدد لازم نبني واحدة جديدة للمحاولة التانية (شوف _onError).
  /// الإلغاء بيرمي [UploadCancelled].
  Future<Map<String, dynamic>> postMultipart(
    String path,
    FormData Function() buildForm, {
    void Function(int sent, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        path,
        data: buildForm(),
        options: Options(
          contentType: Headers.multipartFormDataContentType,
          extra: {'formBuilder': buildForm},
        ),
        onSendProgress: onProgress,
        cancelToken: cancelToken,
      );
      return response.data ?? <String, dynamic>{};
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) throw const UploadCancelled();
      throw ApiException.fromDio(e);
    }
  }

  Future<Map<String, dynamic>> _json(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      final response = await call();
      return response.data ?? <String, dynamic>{};
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  // ------------------------------------------------------------ الـ interceptors

  /// المسارات تحت /auth/ مفتوحة (من غير توكن) ما عدا تغيير كلمة المرور.
  static bool _isPublic(String path) =>
      path.startsWith('/auth/') && path != '/auth/change-password';

  void _onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!_isPublic(options.path)) {
      final token = _session.current?.accessToken;
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final request = error.requestOptions;

    final canRenew = error.response?.statusCode == 401 &&
        !_isPublic(request.path) &&
        request.extra['retried'] != true &&
        _session.current != null;

    if (!canRenew) {
      handler.next(error);
      return;
    }

    switch (await _refresh()) {
      case _RefreshResult.refreshed:
        try {
          request.extra['retried'] = true;

          // الـ FormData بتتقفل بعد الإرسال الأول، فبنبني واحدة جديدة للمحاولة التانية.
          final builder = request.extra['formBuilder'];
          if (builder is FormData Function()) {
            request.data = builder();
          }

          handler.resolve(await dio.fetch<dynamic>(request));
        } on DioException catch (retryError) {
          handler.next(retryError);
        }
      case _RefreshResult.rejected:
        await _session.clear();
        handler.next(error);
      case _RefreshResult.unavailable:
        // مفيش إنترنت وقت التجديد: ما نطلّعش المستخدم، بس الطلب يفشل.
        handler.next(error);
    }
  }

  /// طلبات كتير ممكن تاخد 401 مع بعض، فنجدد مرة واحدة ويشاركوا نتيجتها.
  Future<_RefreshResult> _refresh() {
    final running = _refreshing;
    if (running != null) return running;

    final started = _doRefresh().whenComplete(() => _refreshing = null);
    _refreshing = started;
    return started;
  }

  Future<_RefreshResult> _doRefresh() async {
    final current = _session.current;
    if (current == null) return _RefreshResult.rejected;

    try {
      final response = await _plain.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': current.refreshToken},
      );
      await _session.save(AuthSession.fromJson(response.data!));
      return _RefreshResult.refreshed;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 400 || status == 401 || status == 403) {
        return _RefreshResult.rejected;
      }
      return _RefreshResult.unavailable;
    }
  }
}
