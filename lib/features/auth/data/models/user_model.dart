class DriverModel {
  final String id;
  const DriverModel({required this.id});
  factory DriverModel.fromJson(Map<String, dynamic> json) =>
      DriverModel(id: json['id'] as String);
}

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

class ParentModel {
  final String id;
  const ParentModel({required this.id});
  factory ParentModel.fromJson(Map<String, dynamic> json) =>
      ParentModel(id: json['id'] as String);
}

class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? image;
  final String? phoneNumber;
  final String role;
  final DriverModel? driver;
  final TeacherModel? teacher;
  final StudentModel? student;
  final ParentModel? parent;

  const UserModel({
    required this.id,
    required this.email,
    this.name,
    this.image,
    this.phoneNumber,
    required this.role,
    this.driver,
    this.teacher,
    this.student,
    this.parent,
  });

  /// The actual role derived from which sub-object is non-null.
  /// The API always returns role: "USER"; real role lives in the sub-objects.
  String get effectiveRole {
    if (driver != null) return 'DRIVER';
    if (teacher != null) return 'TEACHER';
    if (student != null) return 'STUDENT';
    if (parent != null) return 'PARENT';
    return role;
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        email: json['email'] as String,
        name: json['name'] as String?,
        image: json['image'] as String?,
        phoneNumber: json['phoneNumber'] as String?,
        role: json['role'] as String? ?? 'STUDENT',
        driver: json['driver'] != null
            ? DriverModel.fromJson(json['driver'] as Map<String, dynamic>)
            : null,
        teacher: json['teacher'] != null
            ? TeacherModel.fromJson(json['teacher'] as Map<String, dynamic>)
            : null,
        student: json['student'] != null
            ? StudentModel.fromJson(json['student'] as Map<String, dynamic>)
            : null,
        parent: json['parent'] != null
            ? ParentModel.fromJson(json['parent'] as Map<String, dynamic>)
            : null,
      );

  // Serialize with effectiveRole so the cached value is always correct.
  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'image': image,
        'phoneNumber': phoneNumber,
        'role': effectiveRole,
      };
}
