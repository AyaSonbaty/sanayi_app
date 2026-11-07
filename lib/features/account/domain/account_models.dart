/// بيانات الحساب كما يرجعها `GET /me/profile` و`PUT /me`.
class AccountProfile {
  const AccountProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.emailConfirmed,
    required this.areaId,
  });

  factory AccountProfile.fromJson(Map<String, dynamic> json) => AccountProfile(
        id: (json['id'] ?? '').toString(),
        fullName: (json['fullName'] ?? '').toString(),
        email: (json['email'] ?? '').toString(),
        phone: (json['phone'] ?? '').toString(),
        role: (json['role'] ?? '').toString(),
        emailConfirmed: json['emailConfirmed'] == true,
        areaId: json['areaId']?.toString(),
      );

  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String role;
  final bool emailConfirmed;
  final String? areaId;
}
