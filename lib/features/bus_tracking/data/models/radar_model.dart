class RadarModel {
  final String id;
  final String? name;
  final double lat;
  final double lng;
  final double distance; // kilometres

  const RadarModel({
    required this.id,
    this.name,
    required this.lat,
    required this.lng,
    required this.distance,
  });

  factory RadarModel.fromJson(Map<String, dynamic> j) => RadarModel(
        id: j['id'] as String,
        name: j['name'] as String?,
        lat: (j['lat'] as num).toDouble(),
        lng: (j['lng'] as num).toDouble(),
        distance: (j['distance'] as num).toDouble(),
      );

  int get distanceMetres => (distance * 1000).round();
}
