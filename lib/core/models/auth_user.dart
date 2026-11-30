class AuthUser {
  const AuthUser(
      {required this.id,
      required this.name,
      this.phone,
      this.email,
      this.avatar,
      this.role = 'delivery',
      this.deletionScheduledFor});

  final int id;
  final String name;
  final String? phone;
  final String? email;
  final String? avatar;
  final String role;

  /// Set while an account deletion waits out its grace period.
  final DateTime? deletionScheduledFor;

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String?,
        email: json['email'] as String?,
        avatar: json['avatar'] as String?,
        role: json['role'] as String? ?? 'delivery',
        deletionScheduledFor:
            DateTime.tryParse(json['deletion_scheduled_for']?.toString() ?? ''),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'avatar': avatar,
        'role': role,
        'deletion_scheduled_for': deletionScheduledFor?.toIso8601String(),
      };
}
