import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_linux_method_channel.dart';

abstract class FlutterSimpleLocationLinuxPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationLinuxPlatform.
  FlutterSimpleLocationLinuxPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationLinuxPlatform _instance =
      MethodChannelFlutterSimpleLocationLinux();

  /// The default instance of [FlutterSimpleLocationLinuxPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationLinux].
  static FlutterSimpleLocationLinuxPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationLinuxPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationLinuxPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
