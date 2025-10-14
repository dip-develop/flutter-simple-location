import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_linux/flutter_simple_location_linux.dart';
import 'package:flutter_simple_location_linux/flutter_simple_location_linux_platform_interface.dart';
import 'package:flutter_simple_location_linux/flutter_simple_location_linux_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationLinuxPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationLinuxPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationLinuxPlatform initialPlatform =
      FlutterSimpleLocationLinuxPlatform.instance;

  test('$MethodChannelFlutterSimpleLocationLinux is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterSimpleLocationLinux>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterSimpleLocationLinux flutterSimpleLocationLinuxPlugin =
        FlutterSimpleLocationLinux();
    MockFlutterSimpleLocationLinuxPlatform fakePlatform =
        MockFlutterSimpleLocationLinuxPlatform();
    FlutterSimpleLocationLinuxPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationLinuxPlugin.getPlatformVersion(), '42');
  });
}
