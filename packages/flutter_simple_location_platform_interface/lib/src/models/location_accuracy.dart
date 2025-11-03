import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_accuracy.g.dart';

/// Enum representing different location accuracy levels.
class LocationAccuracy extends EnumClass {
  /// Lowest accuracy (~3000m)
  static const LocationAccuracy lowest = _$lowest;

  /// Low accuracy (~1000m)
  static const LocationAccuracy low = _$low;

  /// Medium accuracy (~100m)
  static const LocationAccuracy medium = _$medium;

  /// High accuracy (~10m) - Default
  static const LocationAccuracy high = _$high;

  /// Best accuracy (~3m) - Uses GPS
  static const LocationAccuracy best = _$best;

  /// Navigation accuracy - Optimized for turn-by-turn navigation
  static const LocationAccuracy navigation = _$navigation;

  const LocationAccuracy._(super.name);

  static BuiltSet<LocationAccuracy> get values => _$values;

  static LocationAccuracy valueOf(String name) => _$valueOf(name);

  static Serializer<LocationAccuracy> get serializer =>
      _$locationAccuracySerializer;

  static final List<LocationAccuracy> _orderedValues = values.toList(
    growable: false,
  );

  /// Zero-based ordinal matching the original enum indices.
  int get ordinal => _orderedValues.indexOf(this);
}
