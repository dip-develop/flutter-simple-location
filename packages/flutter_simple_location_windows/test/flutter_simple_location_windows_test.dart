import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_windows/flutter_simple_location_windows.dart';
import 'package:flutter_simple_location_windows/flutter_simple_location_windows_platform_interface.dart';
import 'package:flutter_simple_location_windows/flutter_simple_location_windows_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationWindowsPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationWindowsPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationWindowsPlatform initialPlatform =
      FlutterSimpleLocationWindowsPlatform.instance;

  test(
    '$MethodChannelFlutterSimpleLocationWindows is the default instance',
    () {
      expect(
        initialPlatform,
        isInstanceOf<MethodChannelFlutterSimpleLocationWindows>(),
      );
    },
  );

  test('getPlatformVersion', () async {
    FlutterSimpleLocationWindows flutterSimpleLocationWindowsPlugin =
        FlutterSimpleLocationWindows();
    MockFlutterSimpleLocationWindowsPlatform fakePlatform =
        MockFlutterSimpleLocationWindowsPlatform();
    FlutterSimpleLocationWindowsPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationWindowsPlugin.getPlatformVersion(), '42');
  });
}
