import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

import 'flutter_simple_location_android_method_channel.dart';

/// Android implementation of the flutter_simple_location platform interface.
class FlutterSimpleLocationAndroid extends FlutterSimpleLocationPlatform {
  /// Constructs the Android implementation.
  FlutterSimpleLocationAndroid({
    MethodChannelFlutterSimpleLocationAndroid? methodChannel,
  }) : _methodChannel =
           methodChannel ?? MethodChannelFlutterSimpleLocationAndroid();

  /// Registers this class as the platform implementation for Android.
  @pragma('vm:entry-point')
  static void registerWith() {
    FlutterSimpleLocationPlatform.instance = FlutterSimpleLocationAndroid();
  }

  /// The method channel used to interact with the native platform.
  final MethodChannelFlutterSimpleLocationAndroid _methodChannel;

  @override
  Future<LocationData> getCurrentLocation({LocationSettings? settings}) {
    return _methodChannel.getCurrentLocation(settings: settings);
  }

  @override
  Future<LocationData?> getLastKnownLocation({LocationSettings? settings}) {
    return _methodChannel.getLastKnownLocation(settings: settings);
  }

  @override
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    return _methodChannel.getLocationStream(
      settings: settings,
      interval: interval,
    );
  }

  @override
  Stream<LocationData> onLocationChanged({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    return _methodChannel.onLocationChanged(
      settings: settings,
      interval: interval,
    );
  }

  @override
  Future<bool> isLocationServiceEnabled() {
    return _methodChannel.isLocationServiceEnabled();
  }

  @override
  Future<bool> isMockModeEnabled() {
    return _methodChannel.isMockModeEnabled();
  }
}
