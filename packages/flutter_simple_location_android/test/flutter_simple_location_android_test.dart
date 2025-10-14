import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android_platform_interface.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSimpleLocationAndroidPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSimpleLocationAndroidPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterSimpleLocationAndroidPlatform initialPlatform =
      FlutterSimpleLocationAndroidPlatform.instance;

  test(
    '$MethodChannelFlutterSimpleLocationAndroid is the default instance',
    () {
      expect(
        initialPlatform,
        isInstanceOf<MethodChannelFlutterSimpleLocationAndroid>(),
      );
    },
  );

  test('getPlatformVersion', () async {
    FlutterSimpleLocationAndroid flutterSimpleLocationAndroidPlugin =
        FlutterSimpleLocationAndroid();
    MockFlutterSimpleLocationAndroidPlatform fakePlatform =
        MockFlutterSimpleLocationAndroidPlatform();
    FlutterSimpleLocationAndroidPlatform.instance = fakePlatform;

    expect(await flutterSimpleLocationAndroidPlugin.getPlatformVersion(), '42');
  });
}
