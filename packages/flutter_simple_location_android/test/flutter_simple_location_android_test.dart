import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';
import 'package:mockito/mockito.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'mocks.mocks.dart';

class TokenAwareMockFlutterSimpleLocationPlatform
    extends MockFlutterSimpleLocationPlatform
    with MockPlatformInterfaceMixin {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FlutterSimpleLocationPlatform originalPlatform;

  setUp(() {
    originalPlatform = FlutterSimpleLocationPlatform.instance;
  });

  tearDown(() {
    FlutterSimpleLocationPlatform.instance = originalPlatform;
  });

  test('FlutterSimpleLocationAndroid can be instantiated', () {
    expect(FlutterSimpleLocationAndroid(), isNotNull);
  });

  test('registerWith sets the platform instance', () {
    FlutterSimpleLocationAndroid.registerWith();
    expect(
      FlutterSimpleLocationPlatform.instance,
      isInstanceOf<FlutterSimpleLocationAndroid>(),
    );
  });

  group('location methods with mock method channel', () {
    late MockMethodChannelFlutterSimpleLocationAndroid mockMethodChannel;
    late FlutterSimpleLocationAndroid plugin;

    setUp(() {
      mockMethodChannel = MockMethodChannelFlutterSimpleLocationAndroid();
      plugin = FlutterSimpleLocationAndroid(methodChannel: mockMethodChannel);
    });

    test('getCurrentLocation delegates to method channel', () async {
      // Arrange
      final expectedLocation = LocationData(
        latitude: 37.4219983,
        longitude: -122.084,
        timestamp: DateTime.now(),
      );

      when(
        mockMethodChannel.getCurrentLocation(settings: anyNamed('settings')),
      ).thenAnswer((_) async => expectedLocation);

      // Act
      final result = await plugin.getCurrentLocation();

      // Assert
      expect(result, equals(expectedLocation));
      verify(
        mockMethodChannel.getCurrentLocation(settings: anyNamed('settings')),
      ).called(1);
    });

    test('getCurrentLocation with settings delegates correctly', () async {
      // Arrange
      final settings = LocationSettings(
        (builder) => builder
          ..accuracy = LocationAccuracy.high
          ..timeLimit = 30
          ..distanceFilter = 10.0,
      );
      final expectedLocation = LocationData(
        latitude: 37.4219983,
        longitude: -122.084,
        timestamp: DateTime.now(),
      );

      when(
        mockMethodChannel.getCurrentLocation(settings: settings),
      ).thenAnswer((_) async => expectedLocation);

      // Act
      final result = await plugin.getCurrentLocation(settings: settings);

      // Assert
      expect(result, equals(expectedLocation));
      verify(
        mockMethodChannel.getCurrentLocation(settings: settings),
      ).called(1);
    });

    test('getLastKnownLocation delegates to method channel', () async {
      // Arrange
      final expectedLocation = LocationData(
        latitude: 10,
        longitude: 20,
        timestamp: DateTime.now(),
      );

      when(
        mockMethodChannel.getLastKnownLocation(settings: anyNamed('settings')),
      ).thenAnswer((_) async => expectedLocation);

      // Act
      final result = await plugin.getLastKnownLocation();

      // Assert
      expect(result, equals(expectedLocation));
      verify(
        mockMethodChannel.getLastKnownLocation(settings: anyNamed('settings')),
      ).called(1);
    });

    test(
      'getLastKnownLocation returns null when method channel returns null',
      () async {
        // Arrange
        when(
          mockMethodChannel.getLastKnownLocation(
            settings: anyNamed('settings'),
          ),
        ).thenAnswer((_) async => null);

        // Act
        final result = await plugin.getLastKnownLocation();

        // Assert
        expect(result, isNull);
        verify(
          mockMethodChannel.getLastKnownLocation(
            settings: anyNamed('settings'),
          ),
        ).called(1);
      },
    );

    test('isLocationServiceEnabled delegates to method channel', () async {
      // Arrange
      when(
        mockMethodChannel.isLocationServiceEnabled(),
      ).thenAnswer((_) async => true);

      // Act
      final result = await plugin.isLocationServiceEnabled();

      // Assert
      expect(result, isTrue);
      verify(mockMethodChannel.isLocationServiceEnabled()).called(1);
    });

    test('getLocationStream delegates to method channel', () async {
      // Arrange
      final expectedLocation = LocationData(
        latitude: 37.4219983,
        longitude: -122.084,
        timestamp: DateTime.now(),
      );

      when(
        mockMethodChannel.getLocationStream(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).thenAnswer((_) => Stream.value(expectedLocation));

      // Act
      final stream = plugin.getLocationStream();
      final result = await stream.first;

      // Assert
      expect(result, equals(expectedLocation));
      verify(
        mockMethodChannel.getLocationStream(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).called(1);
    });

    test(
      'onLocationChanged delegates to method channel event stream',
      () async {
        // Arrange
        final expectedLocation = LocationData(
          latitude: 1,
          longitude: 2,
          timestamp: DateTime.now(),
        );

        when(
          mockMethodChannel.onLocationChanged(
            settings: anyNamed('settings'),
            interval: anyNamed('interval'),
          ),
        ).thenAnswer((_) => Stream.value(expectedLocation));

        // Act
        final stream = plugin.onLocationChanged();
        final result = await stream.first;

        // Assert
        expect(result, equals(expectedLocation));
        verify(
          mockMethodChannel.onLocationChanged(
            settings: anyNamed('settings'),
            interval: anyNamed('interval'),
          ),
        ).called(1);
      },
    );

    test('isMockModeEnabled delegates to method channel', () async {
      // Arrange
      when(mockMethodChannel.isMockModeEnabled()).thenAnswer((_) async => true);

      // Act
      final result = await plugin.isMockModeEnabled();

      // Assert
      expect(result, isTrue);
      verify(mockMethodChannel.isMockModeEnabled()).called(1);
    });

    test('getLocationStream with custom settings and interval', () async {
      // Arrange
      final settings = LocationSettings(
        (builder) => builder..accuracy = LocationAccuracy.best,
      );
      final interval = const Duration(seconds: 10);
      final expectedLocation = LocationData(
        latitude: 37.4219983,
        longitude: -122.084,
        timestamp: DateTime.now(),
      );

      when(
        mockMethodChannel.getLocationStream(
          settings: settings,
          interval: interval,
        ),
      ).thenAnswer((_) => Stream.value(expectedLocation));

      // Act
      final stream = plugin.getLocationStream(
        settings: settings,
        interval: interval,
      );
      final result = await stream.first;

      // Assert
      expect(result, equals(expectedLocation));
      verify(
        mockMethodChannel.getLocationStream(
          settings: settings,
          interval: interval,
        ),
      ).called(1);
    });
  });

  group('platform integration', () {
    late TokenAwareMockFlutterSimpleLocationPlatform mockPlatform;

    setUp(() {
      mockPlatform = TokenAwareMockFlutterSimpleLocationPlatform();
      FlutterSimpleLocationPlatform.instance = mockPlatform;
    });

    test('platform calls are made correctly', () async {
      // Arrange
      final expectedLocation = LocationData(
        latitude: 37.4219983,
        longitude: -122.084,
        timestamp: DateTime.now(),
      );

      when(
        mockPlatform.getCurrentLocation(settings: anyNamed('settings')),
      ).thenAnswer((_) async => expectedLocation);

      when(
        mockPlatform.getLastKnownLocation(settings: anyNamed('settings')),
      ).thenAnswer((_) async => expectedLocation);

      when(
        mockPlatform.isLocationServiceEnabled(),
      ).thenAnswer((_) async => true);

      when(
        mockPlatform.getLocationStream(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).thenAnswer((_) => Stream.value(expectedLocation));

      when(
        mockPlatform.onLocationChanged(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).thenAnswer((_) => Stream.value(expectedLocation));

      when(mockPlatform.isMockModeEnabled()).thenAnswer((_) async => false);

      // Act & Assert
      final location = await mockPlatform.getCurrentLocation();
      expect(location.latitude, 37.4219983);

      final cachedLocation = await mockPlatform.getLastKnownLocation();
      expect(cachedLocation?.longitude, -122.084);

      final isEnabled = await mockPlatform.isLocationServiceEnabled();
      expect(isEnabled, isTrue);

      final stream = mockPlatform.getLocationStream();
      final streamLocation = await stream.first;
      expect(streamLocation.latitude, 37.4219983);

      final changeStream = mockPlatform.onLocationChanged();
      final changeLocation = await changeStream.first;
      expect(changeLocation.longitude, -122.084);

      final isMock = await mockPlatform.isMockModeEnabled();
      expect(isMock, isFalse);

      // Verify interactions
      verify(
        mockPlatform.getCurrentLocation(settings: anyNamed('settings')),
      ).called(1);
      verify(
        mockPlatform.getLastKnownLocation(settings: anyNamed('settings')),
      ).called(1);
      verify(mockPlatform.isLocationServiceEnabled()).called(1);
      verify(
        mockPlatform.getLocationStream(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).called(1);
      verify(
        mockPlatform.onLocationChanged(
          settings: anyNamed('settings'),
          interval: anyNamed('interval'),
        ),
      ).called(1);
      verify(mockPlatform.isMockModeEnabled()).called(1);
    });
  });
}
