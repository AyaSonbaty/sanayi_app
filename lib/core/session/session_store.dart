import 'dart:async';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_models.dart';

class SessionStore {
  SessionStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'auth_session';

  final FlutterSecureStorage _storage;
  final _changes = StreamController<AuthSession?>.broadcast();
  AuthSession? _current;

  /// الجلسة الحالية (null = مفيش مستخدم مسجّل).
  AuthSession? get current => _current;

  /// بيطلع عليه كل تغيير: دخول، تجديد توكن، خروج.
  Stream<AuthSession?> get changes => _changes.stream;

  /// بيقرا الجلسة المحفوظة (بنناديه مرة عند فتح التطبيق).
  Future<AuthSession?> load() async {
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null) {
        _current = null;
        return null;
      }
      _current = AuthSession.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      // محتوى تالف أو مفتاح التشفير اتغيّر (بيحصل بعد إعادة تثبيت التطبيق): نبدأ من غير جلسة.
      _current = null;
      try {
        await _storage.deleteAll();
      } catch (_) {}
    }
    return _current;
  }

  Future<void> save(AuthSession session) async {
    _current = session;
    await _storage.write(key: _key, value: jsonEncode(session.toJson()));
    _changes.add(session);
  }

  Future<void> clear() async {
    _current = null;
    await _storage.delete(key: _key);
    _changes.add(null);
  }

  void dispose() => _changes.close();
}