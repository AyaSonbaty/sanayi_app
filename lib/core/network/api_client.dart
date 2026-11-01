import 'dart:async';

import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../session/auth_models.dart';
import '../session/session_store.dart';
import 'api_exception.dart';

enum _RefreshResult { refreshed, rejected, unavailable }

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

  Future<Map<String, dynamic>> postJson(String path, {Object? data}) =>
      _json(() => dio.post<Map<String, dynamic>>(path, data: data));

  /// للـ endpoints اللي بترد 204 من غير محتوى.
  Future<void> postNoContent(String path, {Object? data}) async {
    try {
      await dio.post<void>(path, data: data);
    } on DioException catch (e) {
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
          // ملحوظة: رفع الملفات (FormData) هيحتاج معاملة خاصة هنا في المرحلة 2.
          request.extra['retried'] = true;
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