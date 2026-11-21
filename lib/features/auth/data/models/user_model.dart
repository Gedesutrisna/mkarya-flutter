enum UserRole {
  client,
  freelancer;

  String get label => this == UserRole.client ? 'Client' : 'Freelancer';
}

class UserModel {
  final dynamic id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.role = UserRole.client,
  });

  UserModel copyWith({
    dynamic id,
    String? name,
    String? email,
    String? phone,
    UserRole? role,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
    );
  }
}
