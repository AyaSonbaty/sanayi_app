/// الأدوار. الـ API بيرجّعها نص: "Customer" و"Worker" و"Admin".
enum UserRole {
  customer,
  worker,
  admin;

  static UserRole parse(String value) => switch (value.toLowerCase()) {
        'customer' => UserRole.customer,
        'worker' => UserRole.worker,
        'admin' => UserRole.admin,
        _ => throw FormatException('Unknown role: $value'),
      };

  /// الاسم اللي الـ API بيستخدمه.
  String get apiName => switch (this) {
        UserRole.customer => 'Customer',
        UserRole.worker => 'Worker',
        UserRole.admin => 'Admin',
      };
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.emailConfirmed,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        id: json['id'] as String,
        fullName: json['fullName'] as String,
        email: json['email'] as String,
        phone: json['phone'] as String?,
        role: UserRole.parse(json['role'] as String),
        emailConfirmed: json['emailConfirmed'] as bool,
      );

  final String id;
  final String fullName;
  final String email;
  final String? phone;
  final UserRole role;
  final bool emailConfirmed;

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'role': role.apiName,
        'emailConfirmed': emailConfirmed,
      };
}

/// رد الـ API بعد تسجيل الدخول أو تأكيد الإيميل أو تجديد التوكن.
class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.accessTokenExpiresAt,
    required this.refreshToken,
    required this.user,
  });

  factory AuthSession.fromJson(Map<String, dynamic> json) => AuthSession(
        accessToken: json['accessToken'] as String,
        accessTokenExpiresAt:
            DateTime.parse(json['accessTokenExpiresAt'] as String),
        refreshToken: json['refreshToken'] as String,
        user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
      );

  final String accessToken;
  final DateTime accessTokenExpiresAt;
  final String refreshToken;
  final AuthUser user;

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'accessTokenExpiresAt': accessTokenExpiresAt.toUtc().toIso8601String(),
        'refreshToken': refreshToken,
        'user': user.toJson(),
      };
}