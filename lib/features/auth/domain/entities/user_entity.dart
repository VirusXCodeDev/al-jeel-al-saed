class UserEntity {
  final String id;
  final String email;
  final String? name;
  final String? image;
  final String? phoneNumber;
  final String role;

  const UserEntity({
    required this.id,
    required this.email,
    this.name,
    this.image,
    this.phoneNumber,
    required this.role,
  });
}
