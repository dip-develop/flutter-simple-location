import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_macos_method_channel.dart';

abstract class FlutterSimpleLocationMacosPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationMacosPlatform.
  FlutterSimpleLocationMacosPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationMacosPlatform _instance =
      MethodChannelFlutterSimpleLocationMacos();

  /// The default instance of [FlutterSimpleLocationMacosPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationMacos].
  static FlutterSimpleLocationMacosPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationMacosPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationMacosPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
