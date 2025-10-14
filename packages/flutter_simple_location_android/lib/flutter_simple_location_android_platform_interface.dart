import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_android_method_channel.dart';

abstract class FlutterSimpleLocationAndroidPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationAndroidPlatform.
  FlutterSimpleLocationAndroidPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationAndroidPlatform _instance =
      MethodChannelFlutterSimpleLocationAndroid();

  /// The default instance of [FlutterSimpleLocationAndroidPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationAndroid].
  static FlutterSimpleLocationAndroidPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationAndroidPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationAndroidPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
