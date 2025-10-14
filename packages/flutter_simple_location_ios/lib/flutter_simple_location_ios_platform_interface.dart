import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_ios_method_channel.dart';

abstract class FlutterSimpleLocationIosPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationIosPlatform.
  FlutterSimpleLocationIosPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationIosPlatform _instance =
      MethodChannelFlutterSimpleLocationIos();

  /// The default instance of [FlutterSimpleLocationIosPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationIos].
  static FlutterSimpleLocationIosPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationIosPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationIosPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
