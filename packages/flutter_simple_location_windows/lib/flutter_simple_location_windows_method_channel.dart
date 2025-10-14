import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_simple_location_windows_platform_interface.dart';

/// An implementation of [FlutterSimpleLocationWindowsPlatform] that uses method channels.
class MethodChannelFlutterSimpleLocationWindows
    extends FlutterSimpleLocationWindowsPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_simple_location_windows');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
