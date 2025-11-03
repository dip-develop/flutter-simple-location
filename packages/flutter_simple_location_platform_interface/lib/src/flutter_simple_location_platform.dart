import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'models/models.dart';

/// The interface that implementations of flutter_simple_location must implement.
///
/// Platform implementations should extend this class rather than implement it as
/// `FlutterSimpleLocationPlatform` provides common functionality.
abstract class FlutterSimpleLocationPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationPlatform.
  FlutterSimpleLocationPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationPlatform _instance = _PlaceholderImplementation();

  /// The default instance of [FlutterSimpleLocationPlatform] to use.
  ///
  /// Defaults to [_PlaceholderImplementation].
  static FlutterSimpleLocationPlatform get instance => _instance;

  /// Returns true when the current instance is the placeholder implementation.
  static bool get isPlaceholderInstance =>
      _instance is _PlaceholderImplementation;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Gets the current location of the device.
  ///
  /// Returns a [LocationData] containing latitude, longitude, and other
  /// location information.
  ///
  /// The [settings] parameter can be used to customize the location request.
  Future<LocationData> getCurrentLocation({LocationSettings? settings}) {
    throw UnimplementedError('getCurrentLocation() has not been implemented.');
  }

  /// Returns the most recently cached location if available.
  ///
  /// Returns `null` when the platform has no cached location.
  Future<LocationData?> getLastKnownLocation({LocationSettings? settings}) {
    throw UnimplementedError(
      'getLastKnownLocation() has not been implemented.',
    );
  }

  /// Gets a stream of location updates.
  ///
  /// Returns a [Stream] of [LocationData] for continuous location tracking.
  /// This should only be used in foreground contexts.
  ///
  /// The [settings] parameter can be used to customize the location request.
  /// The [interval] parameter controls how frequently locations are emitted.
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    throw UnimplementedError('getLocationStream() has not been implemented.');
  }

  /// Listens for location change notifications emitted by the platform.
  ///
  /// Implementations should emit updates as soon as they arrive from the
  /// underlying provider, respecting any `settings` and `interval` hints.
  Stream<LocationData> onLocationChanged({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  }) {
    throw UnimplementedError('onLocationChanged() has not been implemented.');
  }

  /// Checks if location services are enabled on the device.
  ///
  /// Returns `true` if location services are enabled, `false` otherwise.
  Future<bool> isLocationServiceEnabled() {
    throw UnimplementedError(
      'isLocationServiceEnabled() has not been implemented.',
    );
  }

  /// Indicates whether the platform is currently operating in mock mode.
  ///
  /// Returns `true` when mock locations are permitted or currently in use.
  Future<bool> isMockModeEnabled() {
    throw UnimplementedError('isMockModeEnabled() has not been implemented.');
  }
}

/// A placeholder implementation that throws unimplemented errors.
class _PlaceholderImplementation extends FlutterSimpleLocationPlatform {}
