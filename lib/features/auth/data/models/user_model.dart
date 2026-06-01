class TeacherModel {
  final String id;
  final String? schoolId;
  final String? bio;
  final List<String> credentials;

  const TeacherModel({
    required this.id,
    this.schoolId,
    this.bio,
    required this.credentials,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) => TeacherModel(
        id: json['id'] as String,
        schoolId: json['schoolId'] as String?,
        bio: json['bio'] as String?,
        credentials: (json['credentials'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
      );
}

class StudentModel {
  final String id;
  final String? schoolId;
  final String? levelId;

  const StudentModel({required this.id, this.schoolId, this.levelId});

  factory StudentModel.fromJson(Map<String, dynamic> json) => StudentModel(
        id: json['id'] as String,
        schoolId: json['schoolId'] as String?,
        levelId: json['levelId'] as String?,
      );
}

class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? image;
  final String? phoneNumber;
  final String role;
  final TeacherModel? teacher;
  final StudentModel? student;

  const UserModel({
    required this.id,
    required this.email,
    this.name,
    this.image,
    this.phoneNumber,
    required this.role,
    this.teacher,
    this.student,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        email: json['email'] as String,
        name: json['name'] as String?,
        image: json['image'] as String?,
        phoneNumber: json['phoneNumber'] as String?,
        role: json['role'] as String? ?? 'STUDENT',
        teacher: json['teacher'] != null
            ? TeacherModel.fromJson(json['teacher'] as Map<String, dynamic>)
            : null,
        student: json['student'] != null
            ? StudentModel.fromJson(json['student'] as Map<String, dynamic>)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'image': image,
        'phoneNumber': phoneNumber,
        'role': role,
      };
}
