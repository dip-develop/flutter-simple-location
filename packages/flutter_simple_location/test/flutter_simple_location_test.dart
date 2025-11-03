import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location/flutter_simple_location.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

void main() {
  group('FlutterSimpleLocation', () {
    test('LocationData can be created and compared', () {
      final timestamp = DateTime.now();
      final location1 = LocationData(
        (builder) => builder
          ..latitude = 37.7749
          ..longitude = -122.4194
          ..timestamp = timestamp,
      );
      final location2 = LocationData(
        (builder) => builder
          ..latitude = 37.7749
          ..longitude = -122.4194
          ..timestamp = timestamp,
      );
      final location3 = LocationData(
        (builder) => builder
          ..latitude = 40.7589
          ..longitude = -73.9851
          ..timestamp = timestamp,
      );

      expect(location1, equals(location2));
      expect(location1, isNot(equals(location3)));
      expect(location1.toString(), contains('37.7749'));
      expect(location1.toString(), contains('-122.4194'));
    });

    test('LocationAccuracy enum values exist', () {
      expect(LocationAccuracy.values, hasLength(6));
      expect(LocationAccuracy.values.contains(LocationAccuracy.lowest), isTrue);
      expect(LocationAccuracy.values.contains(LocationAccuracy.low), isTrue);
      expect(LocationAccuracy.values.contains(LocationAccuracy.medium), isTrue);
      expect(LocationAccuracy.values.contains(LocationAccuracy.high), isTrue);
      expect(LocationAccuracy.values.contains(LocationAccuracy.best), isTrue);
      expect(
        LocationAccuracy.values.contains(LocationAccuracy.navigation),
        isTrue,
      );
    });
  });
}
