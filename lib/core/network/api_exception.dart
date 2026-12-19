import 'package:dio/dio.dart';

/// أكواد الأخطاء. الجزء الأول نفس أكواد الـ API (ErrorCodes.cs)، وآخر تلاتة بيطلعهم التطبيق نفسه.
abstract final class ApiCodes {
  static const validationFailed = 'validation_failed';
  static const unauthorized = 'unauthorized';
  static const forbidden = 'forbidden';
  static const notFound = 'not_found';
  static const serverError = 'server_error';
  static const invalidCredentials = 'invalid_credentials';
  static const emailTaken = 'email_taken';
  static const emailNotConfirmed = 'email_not_confirmed';
  static const accountDisabled = 'account_disabled';
  static const invalidRefreshToken = 'invalid_refresh_token';
  static const emailSendFailed = 'email_send_failed';
  static const otpInvalid = 'otp_invalid';
  static const otpExpired = 'otp_expired';
  static const otpTooManyAttempts = 'otp_too_many_attempts';
  static const accountHasActiveBookings = 'account_has_active_bookings';
  static const tooManyRequests = 'too_many_requests';

  // من التطبيق، مش من الـ API.
  static const networkError = 'network_error';
  static const timeout = 'timeout';
  static const unknown = 'unknown';
}

/// أي فشل في طلب للـ API، بشكل تفهمه الشاشات.
class ApiException implements Exception {
  const ApiException({
    required this.code,
    this.statusCode,
    this.fieldErrors = const {},
    this.attemptsLeft,
    this.retryAfterSeconds,
  });

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(code: ApiCodes.timeout);
      default:
        break;
    }

    final response = e.response;
    if (response == null) {
      // مفيش رد خالص: مفيش إنترنت، أو السيرفر واقف، أو العنوان غلط.
      return const ApiException(code: ApiCodes.networkError);
    }

    final status = response.statusCode;
    final data = response.data;

    if (data is Map) {
      final errors = <String, List<String>>{};
      final rawErrors = data['errors'];
      if (rawErrors is Map) {
        rawErrors.forEach((key, value) {
          if (value is List) {
            errors[key.toString()] = value.map((v) => v.toString()).toList();
          }
        });
      }

      return ApiException(
        code: data['code']?.toString() ?? ApiCodes.unknown,
        statusCode: status,
        fieldErrors: errors,
        attemptsLeft: (data['attemptsLeft'] as num?)?.toInt(),
        retryAfterSeconds: (data['retryAfterSeconds'] as num?)?.toInt(),
      );
    }

    return ApiException(
      code: (status != null && status >= 500)
          ? ApiCodes.serverError
          : ApiCodes.unknown,
      statusCode: status,
    );
  }

  /// كود ثابت من الـ API (otp_invalid...) أو من التطبيق (network_error...).
  final String code;
  final int? statusCode;

  /// أخطاء الحقول: { 'email': ['invalid'], 'password': ['weak'] }.
  final Map<String, List<String>> fieldErrors;

  /// المحاولات الباقية للكود (من الـ API).
  final int? attemptsLeft;

  /// الثواني قبل ما إعادة الإرسال تتفتح.
  final int? retryAfterSeconds;

  /// الطلب ما وصلش للسيرفر (مفيش إنترنت أو بطيء أو السيرفر واقف).
  bool get isOffline =>
      code == ApiCodes.networkError || code == ApiCodes.timeout;

  @override
  String toString() =>
      'ApiException($code, status: $statusCode, fields: $fieldErrors)';
}