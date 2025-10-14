import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_ios/flutter_simple_location_ios.dart';
import 'package:flutter_simple_location_ios/flutter_simple_location_ios_platform_interface.dart';
import 'package:flutter_simple_location_ios/flutter_simple_location_ios_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationIosPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationIosPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationIosPlatform initialPlatform =
      FlutterSimpleLocationIosPlatform.instance;

  test('$MethodChannelFlutterSimpleLocationIos is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterSimpleLocationIos>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterSimpleLocationIos flutterSimpleLocationIosPlugin =
        FlutterSimpleLocationIos();
    MockFlutterSimpleLocationIosPlatform fakePlatform =
        MockFlutterSimpleLocationIosPlatform();
    FlutterSimpleLocationIosPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationIosPlugin.getPlatformVersion(), '42');
  });
}
