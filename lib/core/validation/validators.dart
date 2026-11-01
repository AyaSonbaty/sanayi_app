import 'western_digits.dart';

/// تحقق سريع على الجهاز علشان المستخدم يشوف الخطأ فورًا. السيرفر هو اللي بيحكم في النهاية.
abstract final class Validators {
  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final _egyptianMobile = RegExp(r'^01[0125]\d{8}$');

  static bool isEmail(String input) {
    final value = input.trim();
    return value.length <= 256 && _email.hasMatch(value);
  }

  /// موبايل مصري: 11 رقم بيبدأ بـ 010 أو 011 أو 012 أو 015.
  static bool isEgyptianMobile(String input) =>
      _egyptianMobile.hasMatch(toWesternDigits(input.trim()));
}