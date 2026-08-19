class BusStudentModel {
  final String id;
  final String busId;
  final String studentId;
  final double? lat;
  final double? lng;
  final String? busNumber;

  const BusStudentModel({
    required this.id,
    required this.busId,
    required this.studentId,
    this.lat,
    this.lng,
    this.busNumber,
  });

  factory BusStudentModel.fromJson(Map<String, dynamic> j) {
    final bus = j['bus'] as Map<String, dynamic>?;
    return BusStudentModel(
      id: j['id'] as String? ?? '',
      busId: j['busId'] as String? ?? '',
      studentId: j['studentId'] as String? ?? '',
      lat: (j['lat'] as num?)?.toDouble(),
      lng: (j['lng'] as num?)?.toDouble(),
      busNumber: bus?['number'] as String?,
    );
  }
}

class ActiveTripModel {
  final String id;
  final String status;
  final String type;
  final String? startedAt;
  final String? schoolName;
  final String? busNumber;
  final String? driverName;
  final double? lat;
  final double? lng;

  const ActiveTripModel({
    required this.id,
    required this.status,
    required this.type,
    this.startedAt,
    this.schoolName,
    this.busNumber,
    this.driverName,
    this.lat,
    this.lng,
  });

  bool get isInProgress => status == 'IN_PROGRESS';
  bool get isPickup => type == 'PICKUP';

  factory ActiveTripModel.fromJson(Map<String, dynamic> j) {
    final school = j['school'] as Map<String, dynamic>?;
    final bus = j['bus'] as Map<String, dynamic>?;
    final driver = j['driver'] as Map<String, dynamic>?;
    final driverUser = driver?['user'] as Map<String, dynamic>?;
    final location = j['location'] as Map<String, dynamic>?;
    return ActiveTripModel(
      id: j['id'] as String? ?? '',
      status: j['status'] as String? ?? '',
      type: j['type'] as String? ?? '',
      startedAt: j['startedAt'] as String?,
      schoolName: school?['name'] as String?,
      busNumber: bus?['number'] as String?,
      driverName: driverUser?['name'] as String?,
      lat: (location?['lat'] as num?)?.toDouble(),
      lng: (location?['lng'] as num?)?.toDouble(),
    );
  }
}

class StudentTrackingContext {
  final BusStudentModel? busStudent;
  final ActiveTripModel? activeTrip;

  const StudentTrackingContext({this.busStudent, this.activeTrip});

  factory StudentTrackingContext.fromJson(Map<String, dynamic> j) =>
      StudentTrackingContext(
        busStudent: j['busStudent'] != null
            ? BusStudentModel.fromJson(j['busStudent'] as Map<String, dynamic>)
            : null,
        activeTrip: j['activeTrip'] != null
            ? ActiveTripModel.fromJson(j['activeTrip'] as Map<String, dynamic>)
            : null,
      );
}
