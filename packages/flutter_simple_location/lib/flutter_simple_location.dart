import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter_simple_location_android/flutter_simple_location_android.dart'
    as android_impl;
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

export 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart'
    show LocationData, LocationSettings, LocationAccuracy;

/// 🌍 Modern Flutter plugin for GPS and location services.
///
/// This plugin focuses on core location functionality and integrates
/// seamlessly with other specialized packages like permission_handler
/// for permissions and workmanager for background tasks.
class FlutterSimpleLocation {
  FlutterSimpleLocation._();

  /// Gets the current location of the device.
  ///
  /// Returns a [LocationData] containing latitude, longitude, and other
  /// location information.
  ///
  /// The [settings] parameter can be used to customize the location request.
  ///
  /// Throws a [PlatformException] if location services are disabled or
  /// permission is denied. Use permission_handler package to handle permissions.
  ///
  /// Example:
  /// ```dart
  /// final location = await FlutterSimpleLocation.getCurrentLocation(
  ///   settings: LocationSettings(
  ///     (builder) => builder
  ///       ..accuracy = LocationAccuracy.high
  ///       ..timeLimit = 15,
  ///   ),
  /// );
  /// ```
  static Future<LocationData> getCurrentLocation({LocationSettings? settings}) {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.getCurrentLocation(
      settings: settings,
    );
  }

  /// Returns the most recent cached location if one is available on the
  /// platform. When no cached reading exists, `null` is returned.
  static Future<LocationData?> getLastKnownLocation({
    LocationSettings? settings,
  }) {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.getLastKnownLocation(
      settings: settings,
    );
  }

  /// Gets a stream of location updates.
  ///
  /// Returns a [Stream] of [LocationData] for continuous location tracking.
  /// This should only be used in foreground contexts.
  ///
  /// The [settings] parameter can be used to customize the location request.
  /// The [interval] parameter controls how frequently locations are emitted.
  ///
  /// Note: For background location tracking, use this plugin with background
  /// task packages like workmanager or flutter_foreground_task.
  ///
  /// Example:
  /// ```dart
  /// final locationStream = FlutterSimpleLocation.getLocationStream(
  ///   settings: LocationSettings(
  ///     (builder) => builder..accuracy = LocationAccuracy.high,
  ///   ),
  ///   interval: Duration(seconds: 10),
  /// );
  ///
  /// locationStream.listen((location) {
  ///   print('Location: ${location.latitude}, ${location.longitude}');
  /// });
  /// ```
  static Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.getLocationStream(
      settings: settings,
      interval: interval,
    );
  }

  /// Subscribes to the platform's native location change stream. Updates are
  /// pushed as soon as the underlying provider reports them.
  static Stream<LocationData> onLocationChanged({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.onLocationChanged(
      settings: settings,
      interval: interval,
    );
  }

  /// Checks if location services are enabled on the device.
  ///
  /// Returns `true` if location services are enabled, `false` otherwise.
  static Future<bool> isLocationServiceEnabled() {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.isLocationServiceEnabled();
  }

  /// Indicates whether the platform is currently operating in mock/location
  /// test mode.
  static Future<bool> isMockModeEnabled() {
    _ensureInitialized();
    return FlutterSimpleLocationPlatform.instance.isMockModeEnabled();
  }
}

bool _initialized = false;

void _ensureInitialized() {
  if (_initialized || !FlutterSimpleLocationPlatform.isPlaceholderInstance) {
    _initialized = true;
    return;
  }

  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    android_impl.FlutterSimpleLocationAndroid.registerWith();
  }

  _initialized = true;
}
