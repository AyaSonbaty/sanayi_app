/// إعدادات الاتصال بالـ API.
abstract final class AppConfig {
  /// الـ emulator بيوصل للابتوب على 10.0.2.2.
  /// موبايل حقيقي: شغّلي التطبيق بـ
  /// `flutter run --dart-define=API_BASE_URL=http://192.168.1.10:5000`
  /// (غيّري الرقم لعنوان اللابتوب على الشبكة).
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:5000',
  );

  static const apiPrefix = '/api/v1';

  static const connectTimeout = Duration(seconds: 10);
  static const receiveTimeout = Duration(seconds: 20);
}