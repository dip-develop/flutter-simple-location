import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'serializers.dart';

part 'location_data.g.dart';

/// Represents location data returned by the platform.
abstract class LocationData
    implements Built<LocationData, LocationDataBuilder> {
  /// Creates [LocationData] instances.
  factory LocationData([void Function(LocationDataBuilder) updates]) =
      _$LocationData;

  /// Internal constructor.
  LocationData._();

  /// The latitude of the location in degrees.
  double get latitude;

  /// The longitude of the location in degrees.
  double get longitude;

  /// The accuracy of the location in meters.
  double? get accuracy;

  /// The altitude of the location in meters.
  double? get altitude;

  /// The heading of the device in degrees.
  double? get heading;

  /// The speed of the device in meters per second.
  double? get speed;

  /// The timestamp when the location was obtained.
  DateTime get timestamp;

  /// Serializer for wire encoding.
  static Serializer<LocationData> get serializer => _$locationDataSerializer;

  /// Converts this model to a JSON-compatible map using the standard
  /// serializers configuration.
  Map<String, dynamic> toJson() {
    final utcFriendly = rebuild(
      (builder) => builder..timestamp = timestamp.toUtc(),
    );

    return standardSerializers.serializeWith(
          LocationData.serializer,
          utcFriendly,
        )
        as Map<String, dynamic>;
  }

  /// Builds a [LocationData] instance from a JSON map produced by [toJson].
  static LocationData fromJson(Map<String, dynamic> json) {
    final deserialized = standardSerializers.deserializeWith(
      LocationData.serializer,
      json,
    )!;

    return deserialized.rebuild(
      (builder) => builder..timestamp = deserialized.timestamp.toLocal(),
    );
  }
}
