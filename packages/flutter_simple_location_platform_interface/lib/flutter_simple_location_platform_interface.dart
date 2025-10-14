import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// The interface that implementations of flutter_simple_location must implement.
///
/// Platform implementations should extend this class rather than implement it as
/// `FlutterSimpleLocationPlatform` provides common functionality.
abstract class FlutterSimpleLocationPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationPlatform.
  FlutterSimpleLocationPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationPlatform _instance = _PlaceholderImplementation();

  /// The default instance of [FlutterSimpleLocationPlatform] to use.
  ///
  /// Defaults to [_PlaceholderImplementation].
  static FlutterSimpleLocationPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Gets the current location of the device.
  ///
  /// Returns a [LocationData] containing latitude, longitude, and other
  /// location information.
  ///
  /// The [settings] parameter can be used to customize the location request.
  Future<LocationData> getCurrentLocation({LocationSettings? settings}) {
    throw UnimplementedError('getCurrentLocation() has not been implemented.');
  }

  /// Gets a stream of location updates.
  ///
  /// Returns a [Stream] of [LocationData] for continuous location tracking.
  /// This should only be used in foreground contexts.
  ///
  /// The [settings] parameter can be used to customize the location request.
  /// The [interval] parameter controls how frequently locations are emitted.
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    throw UnimplementedError('getLocationStream() has not been implemented.');
  }

  /// Checks if location services are enabled on the device.
  ///
  /// Returns `true` if location services are enabled, `false` otherwise.
  Future<bool> isLocationServiceEnabled() {
    throw UnimplementedError(
      'isLocationServiceEnabled() has not been implemented.',
    );
  }
}

/// A placeholder implementation that throws unimplemented errors.
class _PlaceholderImplementation extends FlutterSimpleLocationPlatform {}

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

/// Settings for location requests.
class LocationSettings {
  const LocationSettings({
    this.accuracy = LocationAccuracy.high,
    this.timeLimit = 30,
    this.distanceFilter,
  });

  /// The desired accuracy of the location data.
  final LocationAccuracy accuracy;

  /// The maximum time (in seconds) to wait for a location.
  final int timeLimit;

  /// The minimum distance (in meters) between location updates.
  /// If null, all location updates will be received.
  final double? distanceFilter;

  @override
  String toString() {
    return 'LocationSettings(accuracy: $accuracy, timeLimit: $timeLimit, '
        'distanceFilter: $distanceFilter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is LocationSettings &&
            runtimeType == other.runtimeType &&
            accuracy == other.accuracy &&
            timeLimit == other.timeLimit &&
            distanceFilter == other.distanceFilter;
  }

  @override
  int get hashCode {
    return accuracy.hashCode ^ timeLimit.hashCode ^ distanceFilter.hashCode;
  }
}

/// Enum representing different location accuracy levels.
enum LocationAccuracy {
  /// Lowest accuracy (~3000m)
  lowest,

  /// Low accuracy (~1000m)
  low,

  /// Medium accuracy (~100m)
  medium,

  /// High accuracy (~10m) - Default
  high,

  /// Best accuracy (~3m) - Uses GPS
  best,

  /// Navigation accuracy - Optimized for turn-by-turn navigation
  navigation,
}
