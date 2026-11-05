import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../format/format_x.dart';

/// فتح تطبيق الاتصال أو واتساب برا التطبيق (مفيش شات ولا مكالمات جوه التطبيق).
/// الرقم متخزّن +20XXXXXXXXXX. بنستخدم launchUrl مباشرة من غير canLaunchUrl،
/// علشان Android 11+ ما يحتاجش إعداد إضافي في الـ manifest.
abstract final class ContactLauncher {
  /// tel:01012345678
  static Uri callUri(String storedPhone) =>
      Uri(scheme: 'tel', path: localPhone(storedPhone));

  /// https://wa.me/201012345678 (من غير + ولا صفر البداية).
  static Uri whatsappUri(String storedPhone) {
    final digits = storedPhone.replaceAll(RegExp(r'[^0-9]'), '');
    final international = digits.startsWith('0') ? '20${digits.substring(1)}' : digits;
    return Uri.parse('https://wa.me/$international');
  }

  static Future<bool> call(String storedPhone) => _open(callUri(storedPhone));

  static Future<bool> whatsapp(String storedPhone) =>
      _open(whatsappUri(storedPhone), external: true);

  static Future<bool> _open(Uri uri, {bool external = false}) async {
    try {
      return await launchUrl(
        uri,
        mode: external
            ? LaunchMode.externalApplication
            : LaunchMode.platformDefault,
      );
    } catch (e) {
      debugPrint('launchUrl failed for $uri: $e');
      return false;
    }
  }
}
