/// Represents location data returned by the platform.
class LocationData {
  const LocationData({
    required this.latitude,
    required this.longitude,
    this.accuracy,
    this.altitude,
    this.heading,
    this.speed,
    required this.timestamp,
  });

  /// The latitude of the location in degrees.
  final double latitude;

  /// The longitude of the location in degrees.
  final double longitude;

  /// The accuracy of the location in meters.
  final double? accuracy;

  /// The altitude of the location in meters.
  final double? altitude;

  /// The heading of the device in degrees.
  final double? heading;

  /// The speed of the device in meters per second.
  final double? speed;

  /// The timestamp when the location was obtained.
  final DateTime timestamp;

  @override
  String toString() {
    return 'LocationData(latitude: $latitude, longitude: $longitude, '
        'accuracy: $accuracy, altitude: $altitude, heading: $heading, '
        'speed: $speed, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is LocationData &&
            runtimeType == other.runtimeType &&
            latitude == other.latitude &&
            longitude == other.longitude &&
            accuracy == other.accuracy &&
            altitude == other.altitude &&
            heading == other.heading &&
            speed == other.speed &&
            timestamp == other.timestamp;
  }

  @override
  int get hashCode {
    return latitude.hashCode ^
        longitude.hashCode ^
        accuracy.hashCode ^
        altitude.hashCode ^
        heading.hashCode ^
        speed.hashCode ^
        timestamp.hashCode;
  }
}
