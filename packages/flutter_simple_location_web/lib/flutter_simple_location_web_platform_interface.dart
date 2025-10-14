import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_simple_location_web_method_channel.dart';

abstract class FlutterSimpleLocationWebPlatform extends PlatformInterface {
  /// Constructs a FlutterSimpleLocationWebPlatform.
  FlutterSimpleLocationWebPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSimpleLocationWebPlatform _instance =
      MethodChannelFlutterSimpleLocationWeb();

  /// The default instance of [FlutterSimpleLocationWebPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSimpleLocationWeb].
  static FlutterSimpleLocationWebPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSimpleLocationWebPlatform] when
  /// they register themselves.
  static set instance(FlutterSimpleLocationWebPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
