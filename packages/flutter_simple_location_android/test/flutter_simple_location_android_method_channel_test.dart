import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android_method_channel.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';
import 'package:mockito/mockito.dart';

import 'mocks.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MethodChannelFlutterSimpleLocationAndroid with real channel', () {
    late MethodChannelFlutterSimpleLocationAndroid platform;
    const MethodChannel channel = MethodChannel(
      'flutter_simple_location_android',
    );
    const EventChannel eventChannel = EventChannel(
      'flutter_simple_location_android/location_updates',
    );
    const StandardMethodCodec codec = StandardMethodCodec();

    setUp(() {
      platform = MethodChannelFlutterSimpleLocationAndroid();
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler(eventChannel.name, null);
    });

    group('getCurrentLocation', () {
      test('returns LocationData on success', () async {
        // Arrange
        final expectedTimestamp = DateTime.now().millisecondsSinceEpoch;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
              expect(methodCall.method, 'getCurrentLocation');
              return {
                'latitude': 37.4219983,
                'longitude': -122.084,
                'accuracy': 5.0,
                'timestamp': expectedTimestamp,
              };
            });

        // Act
        final location = await platform.getCurrentLocation();

        // Assert
        expect(location.latitude, 37.4219983);
        expect(location.longitude, -122.084);
        expect(location.accuracy, 5.0);
        expect(location.timestamp.millisecondsSinceEpoch, expectedTimestamp);
      });

      test('passes settings correctly', () async {
        // Arrange
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
              expect(methodCall.method, 'getCurrentLocation');
              final args = methodCall.arguments as Map<dynamic, dynamic>;
              expect(args['accuracy'], 4); // LocationAccuracy.best = index 4
              expect(args['timeLimit'], 60);
              expect(args['distanceFilter'], 10.0);

              return {
                'latitude': 37.4219983,
                'longitude': -122.084,
                'timestamp': DateTime.now().millisecondsSinceEpoch,
              };
            });

        // Act
        await platform.getCurrentLocation(
          settings: LocationSettings(
            (builder) => builder
              ..accuracy = LocationAccuracy.best
              ..timeLimit = 60
              ..distanceFilter = 10.0,
          ),
        );

        // Assert - expectations are in the mock handler
      });

      test('handles platform exceptions correctly', () async {
        // Arrange
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
              throw PlatformException(
                code: 'LOCATION_SERVICES_DISABLED',
                message: 'Location services are disabled',
              );
            });

        // Act & Assert
        expect(
          () => platform.getCurrentLocation(),
          throwsA(
            isA<Exception>().having(
              (e) => e.toString(),
              'message',
              contains('Location services are disabled'),
            ),
          ),
        );
      });
    });

    group('isLocationServiceEnabled', () {
      test('returns true when enabled', () async {
        // Arrange
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
              expect(methodCall.method, 'isLocationServiceEnabled');
              return true;
            });

        // Act
        final isEnabled = await platform.isLocationServiceEnabled();

        // Assert
        expect(isEnabled, isTrue);
      });

      test('returns false when disabled', () async {
        // Arrange
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
              expect(methodCall.method, 'isLocationServiceEnabled');
              return false;
            });

        // Act
        final isEnabled = await platform.isLocationServiceEnabled();

        // Assert
        expect(isEnabled, isFalse);
      });
    });

    group('location streams', () {
      test('onLocationChanged returns stream of LocationData', () async {
        // Arrange
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMessageHandler(eventChannel.name, (
              ByteData? message,
            ) async {
              final MethodCall methodCall = codec.decodeMethodCall(message!);
              if (methodCall.method == 'listen') {
                final args = methodCall.arguments as Map<dynamic, dynamic>?;
                expect(args?['interval'], 100);

                Future.microtask(() {
                  TestDefaultBinaryMessengerBinding
                      .instance
                      .defaultBinaryMessenger
                      .handlePlatformMessage(
                        eventChannel.name,
                        codec.encodeSuccessEnvelope({
                          'latitude': 37.4219983,
                          'longitude': -122.084,
                          'accuracy': 5.0,
                          'timestamp': timestamp,
                        }),
                        (_) {},
                      );
                });

                return codec.encodeSuccessEnvelope(null);
              } else if (methodCall.method == 'cancel') {
                return codec.encodeSuccessEnvelope(null);
              }

              fail('Unexpected call: ${methodCall.method}');
            });

        // Act
        final location = await platform
            .onLocationChanged(interval: const Duration(milliseconds: 100))
            .first;

        // Assert
        expect(location.latitude, 37.4219983);
        expect(location.longitude, -122.084);
        expect(location.timestamp.millisecondsSinceEpoch, timestamp);
      });

      test('getLocationStream proxies event channel updates', () async {
        // Arrange
        int emission = 0;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMessageHandler(eventChannel.name, (
              ByteData? message,
            ) async {
              final MethodCall methodCall = codec.decodeMethodCall(message!);
              if (methodCall.method == 'listen') {
                Future.microtask(() {
                  TestDefaultBinaryMessengerBinding
                      .instance
                      .defaultBinaryMessenger
                      .handlePlatformMessage(
                        eventChannel.name,
                        codec.encodeSuccessEnvelope({
                          'latitude': 10 + emission,
                          'longitude': 20 + emission,
                          'timestamp': DateTime.now().millisecondsSinceEpoch,
                        }),
                        (_) {},
                      );
                  emission++;
                  TestDefaultBinaryMessengerBinding
                      .instance
                      .defaultBinaryMessenger
                      .handlePlatformMessage(
                        eventChannel.name,
                        codec.encodeSuccessEnvelope({
                          'latitude': 10 + emission,
                          'longitude': 20 + emission,
                          'timestamp': DateTime.now().millisecondsSinceEpoch,
                        }),
                        (_) {},
                      );
                });

                return codec.encodeSuccessEnvelope(null);
              } else if (methodCall.method == 'cancel') {
                return codec.encodeSuccessEnvelope(null);
              }

              fail('Unexpected call: ${methodCall.method}');
            });

        // Act
        final locations = await platform.getLocationStream().take(2).toList();

        // Assert
        expect(locations.length, 2);
        expect(locations.first.latitude, 10);
        expect(locations.last.latitude, 11);
      });

      test('onLocationChanged surfaces errors', () async {
        // Arrange
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMessageHandler(eventChannel.name, (
              ByteData? message,
            ) async {
              final MethodCall methodCall = codec.decodeMethodCall(message!);
              if (methodCall.method == 'listen') {
                Future.microtask(() {
                  TestDefaultBinaryMessengerBinding
                      .instance
                      .defaultBinaryMessenger
                      .handlePlatformMessage(
                        eventChannel.name,
                        codec.encodeErrorEnvelope(
                          code: 'PERMISSION_DENIED',
                          message: 'Permission denied',
                        ),
                        (_) {},
                      );
                });

                return codec.encodeSuccessEnvelope(null);
              } else if (methodCall.method == 'cancel') {
                return codec.encodeSuccessEnvelope(null);
              }

              fail('Unexpected call: ${methodCall.method}');
            });

        // Act
        final stream = platform.onLocationChanged();

        // Assert
        await expectLater(
          stream,
          emitsError(
            isA<PlatformException>().having(
              (e) => e.code,
              'code',
              'PERMISSION_DENIED',
            ),
          ),
        );
      });
    });
  });

  group('MethodChannelFlutterSimpleLocationAndroid with mock channel', () {
    late MockMethodChannel mockChannel;
    late MethodChannelFlutterSimpleLocationAndroid platform;

    setUp(() {
      mockChannel = MockMethodChannel();
      platform = MethodChannelFlutterSimpleLocationAndroid(
        methodChannel: mockChannel,
      );
    });

    test(
      'getCurrentLocation calls method channel with correct parameters',
      () async {
        final locationData = {
          'latitude': 37.7749,
          'longitude': -122.4194,
          'accuracy': 5.0,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        };

        when(
          mockChannel.invokeMethod('getCurrentLocation', any),
        ).thenAnswer((_) async => locationData);

        final location = await platform.getCurrentLocation();

        verify(mockChannel.invokeMethod('getCurrentLocation', any)).called(1);

        expect(location.latitude, 37.7749);
        expect(location.longitude, -122.4194);
      },
    );

    test('getCurrentLocation throws exception on platform exception', () async {
      when(mockChannel.invokeMethod('getCurrentLocation', any)).thenThrow(
        PlatformException(
          code: 'LOCATION_SERVICES_DISABLED',
          message: 'Location services are disabled',
        ),
      );

      expect(
        () async => await platform.getCurrentLocation(),
        throwsA(isA<Exception>()),
      );
    });

    test('getLastKnownLocation calls method channel', () async {
      final locationData = {
        'latitude': 1.0,
        'longitude': 2.0,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };

      when(
        mockChannel.invokeMethod<dynamic>('getLastKnownLocation', any),
      ).thenAnswer((_) async => locationData);

      final result = await platform.getLastKnownLocation();

      expect(result?.latitude, 1.0);
      verify(
        mockChannel.invokeMethod<dynamic>('getLastKnownLocation', any),
      ).called(1);
    });

    test('isMockModeEnabled calls method channel', () async {
      when(
        mockChannel.invokeMethod<bool>('isMockModeEnabled'),
      ).thenAnswer((_) async => true);

      final result = await platform.isMockModeEnabled();

      expect(result, isTrue);
      verify(mockChannel.invokeMethod<bool>('isMockModeEnabled')).called(1);
    });

    test('getLocationStream returns stream', () async {
      final stream = platform.getLocationStream();
      expect(stream, isA<Stream<LocationData>>());
    });
  });
}
