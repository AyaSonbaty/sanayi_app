/// قواعد كلمة المرور: 8 أحرف على الأقل، حرف واحد، رقم واحد (0-9).
/// نفس قواعد الـ API (PasswordPolicy.cs)، والسيرفر هو اللي بيحكم في النهاية.
abstract final class PasswordPolicy {
  static const minLength = 8;
  static const maxLength = 128;

  static final _letter = RegExp(r'\p{L}', unicode: true);

  static bool hasMinLength(String password) => password.length >= minLength;

  static bool hasLetter(String password) => _letter.hasMatch(password);

  static bool hasDigit(String password) =>
      password.codeUnits.any((c) => c >= 0x30 && c <= 0x39);

  static bool isValid(String password) =>
      password.length <= maxLength &&
      hasMinLength(password) &&
      hasLetter(password) &&
      hasDigit(password);
}