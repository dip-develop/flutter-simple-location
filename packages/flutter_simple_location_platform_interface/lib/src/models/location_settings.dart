import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'location_accuracy.dart';

part 'location_settings.g.dart';

/// Settings for location requests.
abstract class LocationSettings
    implements Built<LocationSettings, LocationSettingsBuilder> {
  /// Creates [LocationSettings] with optional updates.
  factory LocationSettings([void Function(LocationSettingsBuilder)? updates]) =
      _$LocationSettings;

  /// Internal constructor.
  LocationSettings._();

  /// Applies default values to the builder.
  static void _initializeBuilder(LocationSettingsBuilder builder) {
    builder
      ..accuracy = LocationAccuracy.high
      ..timeLimit = 30;
  }

  /// The desired accuracy of the location data.
  LocationAccuracy get accuracy;

  /// The maximum time (in seconds) to wait for a location.
  int get timeLimit;

  /// The minimum distance (in meters) between location updates.
  /// If null, all location updates will be received.
  double? get distanceFilter;

  /// Serializer for wire encoding.
  static Serializer<LocationSettings> get serializer =>
      _$locationSettingsSerializer;
}
