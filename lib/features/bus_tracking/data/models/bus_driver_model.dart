import 'bus_tracking_model.dart';

class TripStudentModel {
  final String id;
  final String studentId;
  final String? name;
  final String? image;
  final String? parentPhone;
  final bool pickedUp;
  final String? pickedAt;

  const TripStudentModel({
    required this.id,
    required this.studentId,
    this.name,
    this.image,
    this.parentPhone,
    required this.pickedUp,
    this.pickedAt,
  });

  TripStudentModel copyWith({bool? pickedUp, String? pickedAt}) => TripStudentModel(
        id: id,
        studentId: studentId,
        name: name,
        image: image,
        parentPhone: parentPhone,
        pickedUp: pickedUp ?? this.pickedUp,
        pickedAt: pickedAt ?? this.pickedAt,
      );

  factory TripStudentModel.fromJson(Map<String, dynamic> j) {
    final student = j['student'] as Map<String, dynamic>?;
    final user    = student?['user'] as Map<String, dynamic>?;
    final parent  = j['parent'] as Map<String, dynamic>?;
    return TripStudentModel(
      id:          j['id'] as String? ?? '',
      studentId:   j['studentId'] as String? ?? '',
      name:        user?['name'] as String?,
      image:       user?['image'] as String?,
      parentPhone: parent?['phone'] as String?,
      pickedUp:    j['pickedUp'] as bool? ?? false,
      pickedAt:    j['pickedAt'] as String?,
    );
  }
}

class DriverBusModel {
  final String id;
  final String number;
  final String? schoolName;
  final ActiveTripModel? activeTrip;

  const DriverBusModel({
    required this.id,
    required this.number,
    this.schoolName,
    this.activeTrip,
  });

  factory DriverBusModel.fromJson(Map<String, dynamic> j) {
    final bus    = j['bus'] as Map<String, dynamic>? ?? j;
    final school = bus['school'] as Map<String, dynamic>?;
    return DriverBusModel(
      id:         bus['id'] as String? ?? '',
      number:     bus['number'] as String? ?? '',
      schoolName: school?['name'] as String?,
      activeTrip: j['activeTrip'] != null
          ? ActiveTripModel.fromJson(j['activeTrip'] as Map<String, dynamic>)
          : null,
    );
  }
}
