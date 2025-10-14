import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_windows_method_channel.dart';

abstract class FlutterSimpleLocationWindowsPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationWindowsPlatform.
  FlutterSimpleLocationWindowsPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationWindowsPlatform _instance =
      MethodChannelFlutterSimpleLocationWindows();

  /// The default instance of [FlutterSimpleLocationWindowsPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationWindows].
  static FlutterSimpleLocationWindowsPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationWindowsPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationWindowsPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
