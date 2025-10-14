import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_web/flutter_simple_location_web.dart';
import 'package:flutter_simple_location_web/flutter_simple_location_web_platform_interface.dart';
import 'package:flutter_simple_location_web/flutter_simple_location_web_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationWebPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationWebPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationWebPlatform initialPlatform =
      FlutterSimpleLocationWebPlatform.instance;

  test('$MethodChannelFlutterSimpleLocationWeb is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterSimpleLocationWeb>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterSimpleLocationWeb flutterSimpleLocationWebPlugin =
        FlutterSimpleLocationWeb();
    MockFlutterSimpleLocationWebPlatform fakePlatform =
        MockFlutterSimpleLocationWebPlatform();
    FlutterSimpleLocationWebPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationWebPlugin.getPlatformVersion(), '42');
  });
}
