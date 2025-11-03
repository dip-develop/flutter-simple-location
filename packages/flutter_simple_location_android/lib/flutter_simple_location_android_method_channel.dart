import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

/// An implementation that uses method channels to communicate with Android.
class MethodChannelFlutterSimpleLocationAndroid {
  /// Creates a method channel implementation with optional channel injection.
  MethodChannelFlutterSimpleLocationAndroid({
    MethodChannel? methodChannel,
    EventChannel? eventChannel,
  }) : _methodChannel =
           methodChannel ??
           const MethodChannel('flutter_simple_location_android'),
       _eventChannel =
           eventChannel ??
           const EventChannel(
             'flutter_simple_location_android/location_updates',
           );

  /// The method channel used to interact with the native platform.
  final MethodChannel _methodChannel;

  /// The event channel that streams location updates from the native platform.
  final EventChannel _eventChannel;

  /// Exposes the underlying method channel for testing.
  MethodChannel get methodChannel => _methodChannel;

  /// Exposes the underlying event channel for testing.
  EventChannel get eventChannel => _eventChannel;

  /// Gets the current location from the Android platform.
  Future<LocationData> getCurrentLocation({LocationSettings? settings}) async {
    try {
      final result = await _methodChannel.invokeMethod(
        'getCurrentLocation',
        _buildArguments(settings: settings),
      );

      if (result == null) {
        throw Exception('Failed to get location: null result');
      }

      return _parseLocationData(_castLocationMap(result));
    } on PlatformException catch (e) {
      throw _handlePlatformException(e);
    } on TypeError catch (e) {
      throw Exception('Failed to get location: type error - $e');
    } catch (e) {
      throw Exception('Failed to get location: $e');
    }
  }

  /// Returns the most recently cached location, if available.
  Future<LocationData?> getLastKnownLocation({
    LocationSettings? settings,
  }) async {
    try {
      final result = await _methodChannel.invokeMethod<dynamic>(
        'getLastKnownLocation',
        _buildArguments(settings: settings),
      );

      if (result == null) {
        return null;
      }

      return _parseLocationData(_castLocationMap(result));
    } on PlatformException catch (e) {
      throw _handlePlatformException(e);
    } on TypeError catch (e) {
      throw Exception('Failed to get last known location: type error - $e');
    } catch (e) {
      throw Exception('Failed to get last known location: $e');
    }
  }

  /// Gets a stream of location updates from the Android platform.
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    final arguments = _buildArguments(settings: settings, interval: interval);

    return _eventChannel.receiveBroadcastStream(arguments).map<LocationData>((
      dynamic event,
    ) {
      if (event == null) {
        throw Exception('Received null location update');
      }

      return _parseLocationData(_castLocationMap(event));
    });
  }

  /// Checks if location services are enabled on the Android device.
  Future<bool> isLocationServiceEnabled() async {
    try {
      final bool result = await _methodChannel.invokeMethod(
        'isLocationServiceEnabled',
      );
      return result;
    } on PlatformException catch (e) {
      throw _handlePlatformException(e);
    }
  }

  /// Reports whether the platform currently allows mock locations.
  Future<bool> isMockModeEnabled() async {
    try {
      final bool result = await _methodChannel.invokeMethod(
        'isMockModeEnabled',
      );
      return result;
    } on PlatformException catch (e) {
      throw _handlePlatformException(e);
    }
  }

  Map<String, dynamic>? _buildArguments({
    LocationSettings? settings,
    Duration? interval,
  }) {
    if (settings == null && interval == null) {
      return null;
    }

    final Map<String, dynamic> args = {};

    if (settings != null) {
      args['accuracy'] = settings.accuracy.ordinal;
      args['timeLimit'] = settings.timeLimit;
      if (settings.distanceFilter != null) {
        args['distanceFilter'] = settings.distanceFilter;
      }
    }

    if (interval != null) {
      args['interval'] = interval.inMilliseconds;
    }

    return args.isEmpty ? null : args;
  }

  Map<dynamic, dynamic> _castLocationMap(dynamic value) {
    if (value is Map) {
      return Map<dynamic, dynamic>.from(value);
    }

    throw Exception(
      'Failed to parse location result: invalid type ${value.runtimeType}',
    );
  }

  /// Parses location data from the native platform response.
  LocationData _parseLocationData(Map<dynamic, dynamic> data) {
    final latitude = (data['latitude'] as num).toDouble();
    final longitude = (data['longitude'] as num).toDouble();
    final accuracyValue = data['accuracy'];
    final altitudeValue = data['altitude'];
    final headingValue = data['heading'];
    final speedValue = data['speed'];
    final timestampValue = DateTime.fromMillisecondsSinceEpoch(
      (data['timestamp'] as num).toInt(),
    );

    return LocationData(
      (builder) => builder
        ..latitude = latitude
        ..longitude = longitude
        ..timestamp = timestampValue
        ..accuracy = accuracyValue != null
            ? (accuracyValue as num).toDouble()
            : null
        ..altitude = altitudeValue != null
            ? (altitudeValue as num).toDouble()
            : null
        ..heading = headingValue != null
            ? (headingValue as num).toDouble()
            : null
        ..speed = speedValue != null ? (speedValue as num).toDouble() : null,
    );
  }

  /// Handles platform exceptions and converts them to appropriate Dart exceptions.
  Exception _handlePlatformException(PlatformException e) {
    switch (e.code) {
      case 'LOCATION_SERVICES_DISABLED':
        return Exception('Location services are disabled');
      case 'PERMISSION_DENIED':
        return Exception('Location permission denied');
      case 'LOCATION_UNAVAILABLE':
        return Exception('Location is currently unavailable');
      case 'TIMEOUT':
        return Exception('Location request timed out');
      default:
        return Exception('Failed to get location: ${e.message}');
    }
  }
}
