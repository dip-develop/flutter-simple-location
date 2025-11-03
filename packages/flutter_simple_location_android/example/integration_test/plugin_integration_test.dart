// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:flutter_simple_location_android/flutter_simple_location_android.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('location service enabled test', (WidgetTester tester) async {
    final FlutterSimpleLocationAndroid plugin = FlutterSimpleLocationAndroid();

    // Test if location service is enabled (should not throw)
    final bool isEnabled = await plugin.isLocationServiceEnabled();
    expect(isEnabled, isA<bool>());
  });

  testWidgets('getCurrentLocation test', (WidgetTester tester) async {
    final FlutterSimpleLocationAndroid plugin = FlutterSimpleLocationAndroid();

    try {
      // This may fail if permissions are not granted, but should not crash
      final location = await plugin.getCurrentLocation();
      expect(location.latitude, isA<double>());
      expect(location.longitude, isA<double>());
      expect(location.timestamp, isA<DateTime>());
    } catch (e) {
      // Expected if no permissions - just verify it's a proper exception
      expect(e, isA<Exception>());
    }
  });
}
