# Flutter Simple Location

> ⚠️ **ALPHA VERSION** - This package is in active development and not ready for production use.

🌍 **Modern, lightweight Flutter plugin for GPS and location services**

[![pub package](https://img.shields.io/pub/v/flutter_simple_location.svg)](https://pub.dev/packages/flutter_simple_location)
[![popularity](https://img.shields.io/pub/popularity/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)
[![likes](https://img.shields.io/pub/likes/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)
[![pub points](https://img.shields.io/pub/points/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)

## 🎯 What Makes It Different

This plugin focuses on **core location functionality** while integrating seamlessly with specialized packages:

- ✅ **No permission duplication** - Use `permission_handler` for permissions
- ✅ **No background service duplication** - Use `workmanager`, `background_fetch`, or `flutter_foreground_task`
- ✅ **Pure location functionality** - Does one thing exceptionally well
- ✅ **Modern architecture** - Federated plugin with latest Flutter/Dart features

## 🚀 Quick Start

### Installation

```yaml
dependencies:
  flutter_simple_location: ^0.1.0-alpha.1
  permission_handler: ^11.0.0 # For permissions
```

### Basic Usage

```dart
import 'package:flutter_simple_location/flutter_simple_location.dart';
import 'package:permission_handler/permission_handler.dart';

// 1. Handle permissions with permission_handler
final status = await Permission.location.request();
if (!status.isGranted) return;

// 2. Check location services
final isEnabled = await FlutterSimpleLocation.isLocationServiceEnabled();
if (!isEnabled) return;

// 3. Get location
final location = await FlutterSimpleLocation.getCurrentLocation();
print('📍 ${location.latitude}, ${location.longitude}');
```

### Background Integration Example

```dart
import 'package:workmanager/workmanager.dart';
import 'package:flutter_simple_location/flutter_simple_location.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Get location in background
    final location = await FlutterSimpleLocation.getCurrentLocation();
    await processLocationData(location);
    return Future.value(true);
  });
}

// Setup background location
Workmanager().initialize(callbackDispatcher);
Workmanager().registerPeriodicTask(
  "location-task",
  "fetchLocation",
  frequency: Duration(minutes: 15),
);
```

## 📋 API Reference

```dart
class FlutterSimpleLocation {
  /// Get current device location
  static Future<LocationData> getCurrentLocation({
    LocationSettings? settings,
  });

  /// Check if location services are enabled
  static Future<bool> isLocationServiceEnabled();

  /// Get location stream (foreground only)
  static Stream<LocationData> getLocationStream({
    LocationSettings? settings,
    Duration interval = const Duration(seconds: 5),
  });
}

class LocationData {
  final double latitude;
  final double longitude;
  final double? accuracy;     // Accuracy in meters
  final double? altitude;     // Altitude in meters
  final double? speed;        // Speed in m/s
  final double? heading;      // Heading in degrees
  final DateTime timestamp;   // When obtained
}
```

## 🔧 Platform Setup

### Android

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS

Add to `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs location access to provide location-based features.</string>
```

## 🤝 Recommended Packages

```yaml
dependencies:
  permission_handler: ^11.0.0 # For permissions
  workmanager: ^0.6.0 # Background tasks
  flutter_foreground_task: ^8.0.0 # Foreground services
```

## 🏗️ Architecture

This is a **federated plugin** with platform-specific implementations:

- `flutter_simple_location` - Main API (this package)
- `flutter_simple_location_platform_interface` - Common interface
- `flutter_simple_location_android` - Android implementation
- `flutter_simple_location_ios` - iOS implementation
- `flutter_simple_location_web` - Web implementation
- `flutter_simple_location_linux` - Linux implementation
- `flutter_simple_location_macos` - macOS implementation

## 📄 License

MIT License - Copyright 2025 DIP Dev

---

**For complete documentation, examples, and comparisons, see the [main repository](https://github.com/dip-develop/flutter-simple-location).**
from the package authors, and more.
