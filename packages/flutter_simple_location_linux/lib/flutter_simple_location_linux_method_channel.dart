import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_simple_location_linux_platform_interface.dart';

/// An implementation of [FlutterSimpleLocationLinuxPlatform] that uses method channels.
class MethodChannelFlutterSimpleLocationLinux
    extends FlutterSimpleLocationLinuxPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_simple_location_linux');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
