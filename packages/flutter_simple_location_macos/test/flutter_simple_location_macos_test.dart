import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_macos/flutter_simple_location_macos.dart';
import 'package:flutter_simple_location_macos/flutter_simple_location_macos_platform_interface.dart';
import 'package:flutter_simple_location_macos/flutter_simple_location_macos_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationMacosPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationMacosPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationMacosPlatform initialPlatform =
      FlutterSimpleLocationMacosPlatform.instance;

  test('$MethodChannelFlutterSimpleLocationMacos is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterSimpleLocationMacos>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterSimpleLocationMacos flutterSimpleLocationMacosPlugin =
        FlutterSimpleLocationMacos();
    MockFlutterSimpleLocationMacosPlatform fakePlatform =
        MockFlutterSimpleLocationMacosPlatform();
    FlutterSimpleLocationMacosPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationMacosPlugin.getPlatformVersion(), '42');
  });
}
