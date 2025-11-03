// This file is used to generate mocks for testing
// Run: dart run build_runner build

import 'package:flutter/services.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android_method_channel.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([
  MethodChannel,
  FlutterSimpleLocationPlatform,
  MethodChannelFlutterSimpleLocationAndroid,
])
void main() {}
