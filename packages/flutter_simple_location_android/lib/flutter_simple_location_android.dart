import 'flutter_simple_location_android_platform_interface.dart';

class FlutterSimpleLocationAndroid {
  Future<String?> getPlatformVersion() {
    return FlutterSimpleLocationAndroidPlatform.instance.getPlatformVersion();
  }
}
