import 'flutter_simple_location_windows_platform_interface.dart';

class FlutterSimpleLocationWindows {
  Future<String?> getPlatformVersion() {
    return FlutterSimpleLocationWindowsPlatform.instance.getPlatformVersion();
  }
}
