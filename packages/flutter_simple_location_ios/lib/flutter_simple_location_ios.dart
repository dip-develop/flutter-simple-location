import 'flutter_simple_location_ios_platform_interface.dart';

class FlutterSimpleLocationIos {
  Future<String?> getPlatformVersion() {
    return FlutterSimpleLocationIosPlatform.instance.getPlatformVersion();
  }
}
