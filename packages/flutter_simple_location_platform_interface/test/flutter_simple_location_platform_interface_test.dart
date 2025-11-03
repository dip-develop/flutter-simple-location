import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

void main() {
  group('FlutterSimpleLocationPlatform', () {
    test('default instance is placeholder', () {
      expect(
        FlutterSimpleLocationPlatform.instance,
        isA<FlutterSimpleLocationPlatform>(),
      );
    });

    test('platform interface methods throw unimplemented', () async {
      final platform = FlutterSimpleLocationPlatform.instance;

      expect(
        () => platform.getCurrentLocation(),
        throwsA(isA<UnimplementedError>()),
      );

      expect(
        () => platform.getLastKnownLocation(),
        throwsA(isA<UnimplementedError>()),
      );

      expect(
        () => platform.getLocationStream(),
        throwsA(isA<UnimplementedError>()),
      );

      expect(
        () => platform.onLocationChanged(),
        throwsA(isA<UnimplementedError>()),
      );

      expect(
        () => platform.isLocationServiceEnabled(),
        throwsA(isA<UnimplementedError>()),
      );

      expect(
        () => platform.isMockModeEnabled(),
        throwsA(isA<UnimplementedError>()),
      );
    });
  });

  group('LocationData', () {
    test('can be created with required fields', () {
      final timestamp = DateTime.now();
      final location = LocationData(
        latitude: 37.7749,
        longitude: -122.4194,
        timestamp: timestamp,
      );

      expect(location.latitude, 37.7749);
      expect(location.longitude, -122.4194);
      expect(location.timestamp, timestamp);
      expect(location.altitude, isNull);
      expect(location.accuracy, isNull);
      expect(location.heading, isNull);
      expect(location.speed, isNull);
    });
  });

  group('LocationAccuracy', () {
    test('has correct values', () {
      expect(LocationAccuracy.values, hasLength(6));
      expect(LocationAccuracy.values, contains(LocationAccuracy.lowest));
      expect(LocationAccuracy.values, contains(LocationAccuracy.low));
      expect(LocationAccuracy.values, contains(LocationAccuracy.medium));
      expect(LocationAccuracy.values, contains(LocationAccuracy.high));
      expect(LocationAccuracy.values, contains(LocationAccuracy.best));
      expect(LocationAccuracy.values, contains(LocationAccuracy.navigation));
    });
  });

  group('LocationSettings', () {
    test('can be created with default values', () {
      final settings = LocationSettings();
      expect(settings.accuracy, LocationAccuracy.high);
      expect(settings.timeLimit, 30);
      expect(settings.distanceFilter, isNull);
    });
  });
}
