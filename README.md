# Flutter Simple Location

> ⚠️ **ALPHA VERSION** - This project is in active development and not ready for production use. APIs may change significantly before stable release.

🌍 A modern, lightweight Flutter plugin for GPS and location services that focuses on core functionality without reinventing the wheel.

[![pub package](https://img.shields.io/pub/v/flutter_simple_location.svg)](https://pub.dev/packages/flutter_simple_location)
[![popularity](https://img.shields.io/pub/popularity/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)
[![likes](https://img.shields.io/pub/likes/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)
[![pub points](https://img.shields.io/pub/points/flutter_simple_location?logo=dart)](https://pub.dev/packages/flutter_simple_location/score)

## 🎯 Philosophy

This plugin takes a **smart approach** by focusing on what it does best - getting location data - while integrating seamlessly with other specialized packages:

- ✅ **No permission duplication** - Use [`permission_handler`](https://pub.dev/packages/permission_handler) for permissions
- ✅ **No background service duplication** - Use [`background_fetch`](https://pub.dev/packages/background_fetch), [`workmanager`](https://pub.dev/packages/workmanager), or [`flutter_foreground_task`](https://pub.dev/packages/flutter_foreground_task)
- ✅ **Pure location functionality** - Does one thing exceptionally well
- ✅ **Modern architecture** - Built with latest Flutter/Dart features and dependencies

## 🚀 Key Features

- 🌍 **Accurate GPS location** - High-precision coordinate retrieval
- ⚡ **Foreground & Background ready** - Works in any execution context
- 📱 **Cross-platform** - Android, iOS, Web, Linux, macOS, Windows support
- 🏗️ **Federated architecture** - Modular platform implementations
- 🧩 **Composable design** - Integrates with your existing permission/background strategy
- 📦 **Lightweight** - Minimal footprint, maximum functionality
- 🔄 **Modern dependencies** - Always up-to-date with latest ecosystem

## 📦 Architecture

This is a federated plugin with platform-specific implementations:

| Package                                                                                                | Purpose                | Platforms |
| ------------------------------------------------------------------------------------------------------ | ---------------------- | --------- |
| [`flutter_simple_location`](./packages/flutter_simple_location/)                                       | Main API               | All       |
| [`flutter_simple_location_platform_interface`](./packages/flutter_simple_location_platform_interface/) | Common interface       | All       |
| [`flutter_simple_location_android`](./packages/flutter_simple_location_android/)                       | Android implementation | Android   |
| [`flutter_simple_location_ios`](./packages/flutter_simple_location_ios/)                               | iOS implementation     | iOS       |
| [`flutter_simple_location_web`](./packages/flutter_simple_location_web/)                               | Web implementation     | Web       |
| [`flutter_simple_location_linux`](./packages/flutter_simple_location_linux/)                           | Linux implementation   | Linux     |
| [`flutter_simple_location_macos`](./packages/flutter_simple_location_macos/)                           | macOS implementation   | macOS     |
| [`flutter_simple_location_windows`](./packages/flutter_simple_location_windows/)                       | Windows implementation | Windows   |

## 🚀 Quick Start

### Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_simple_location: ^0.1.0-alpha.1
  permission_handler: ^11.0.0 # For permissions (recommended)
```

### Basic Usage

```dart
import 'package:flutter_simple_location/flutter_simple_location.dart';
import 'package:permission_handler/permission_handler.dart';

// 1. Handle permissions (using permission_handler)
final status = await Permission.location.request();
if (!status.isGranted) {
  // Handle permission denied
  return;
}

// 2. Check if location services are enabled
final isEnabled = await FlutterSimpleLocation.isLocationServiceEnabled();
if (!isEnabled) {
  // Prompt user to enable location services
  return;
}

// 3. Get current location
final LocationData location = await FlutterSimpleLocation.getCurrentLocation();
print('📍 Location: ${location.latitude}, ${location.longitude}');
print('🎯 Accuracy: ${location.accuracy}m');
```

## 💡 Integration Examples

### With Background Tasks

```dart
import 'package:workmanager/workmanager.dart';
import 'package:flutter_simple_location/flutter_simple_location.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Get location in background
    final location = await FlutterSimpleLocation.getCurrentLocation();

    // Process location data
    await processLocationData(location);

    return Future.value(true);
  });
}

// Setup background location tracking
Workmanager().initialize(callbackDispatcher);
Workmanager().registerPeriodicTask(
  "location-task",
  "fetchLocation",
  frequency: Duration(minutes: 15),
);
```

### With Foreground Service

```dart
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_simple_location/flutter_simple_location.dart';

class LocationTaskHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, SendPort? sendPort) async {
    // Start location tracking
  }

  @override
  Future<void> onRepeatEvent(DateTime timestamp, SendPort? sendPort) async {
    final location = await FlutterSimpleLocation.getCurrentLocation();
    sendPort?.send(location);
  }
}
```

```dart
class FlutterSimpleLocation {
  /// Get current device location
  static Future<LocationData> getCurrentLocation({
    LocationSettings? settings,
  });

  /// Check if location services are enabled on device
  static Future<bool> isLocationServiceEnabled();

  /// Get continuous location stream (foreground only)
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
  final DateTime timestamp;   // When location was obtained
}

class LocationSettings {
  final LocationAccuracy accuracy;
  final int timeLimit;        // Timeout in seconds
  final double? distanceFilter; // Minimum distance change in meters
}
```

## 🤝 Recommended Integrations

### Permission Management

```yaml
dependencies:
  permission_handler: ^11.0.0 # Recommended for permissions
```

### Background Processing

```yaml
dependencies:
  # Choose one based on your needs:
  workmanager: ^0.6.0 # Android/iOS background tasks
  background_fetch: ^1.3.0 # iOS background app refresh
  flutter_foreground_task: ^8.0.0 # Foreground services
```

## 🔧 Platform Setup

<details>
<summary><strong>Android Configuration</strong></summary>

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<!-- Required permissions -->
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />

<!-- Optional: for background location -->
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
```

</details>

<details>
<summary><strong>iOS Configuration</strong></summary>

Add to `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs location access to provide location-based features.</string>

<!-- Optional: for background location -->
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>This app needs location access to provide location-based features.</string>
```

</details>

<details>
<summary><strong>Web Configuration</strong></summary>

- Works with modern browsers that support Geolocation API
- Requires HTTPS in production
- No additional configuration needed

</details>

## 🏗️ Why Choose Flutter Simple Location?

### ✅ **Focused Approach**

- Does **one thing exceptionally well** - getting location data
- No bloated APIs or unnecessary features
- **Composable** with your existing architecture

### ✅ **Modern & Maintained**

- Built with latest Flutter/Dart features
- **Always up-to-date** dependencies
- **Federated plugin** architecture for best performance

### ✅ **Production Ready**

- Works in **foreground and background**
- **Cross-platform** support (Android, iOS, Web, Linux, macOS, Windows)
- **Thoroughly tested** and documented

### ✅ **Developer Friendly**

- **Clean, simple API** - no confusion
- **Excellent documentation** and examples
- **TypeScript-like** type safety with Dart

## 🤔 Alternatives Comparison

| Feature                 | flutter_simple_location    | geolocator               | location                 |
| ----------------------- | -------------------------- | ------------------------ | ------------------------ |
| **Core Focus**          | ✅ Location only           | ❌ Kitchen sink          | ❌ Kitchen sink          |
| **Permission Handling** | ✅ Use specialized package | ❌ Built-in (duplicated) | ❌ Built-in (duplicated) |
| **Background Ready**    | ✅ Composable design       | ❌ Complex setup         | ❌ Complex setup         |
| **Modern Architecture** | ✅ Federated plugin        | ⚠️ Monolithic            | ⚠️ Monolithic            |
| **Maintenance**         | ✅ Actively maintained     | ⚠️ Occasional updates    | ❌ Less frequent         |

## 🚀 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for detailed information about:

- 🛠️ Development setup and tooling
- 📋 Coding standards and best practices  
- 🧪 Testing requirements
- 📝 Documentation guidelines
- 🔄 Pull request process

### Quick Start for Contributors

This project uses a monorepo structure with:
- **Pub Workspaces** for dependency management
- **Melos** for monorepo tooling
- **GitHub Actions** for CI/CD

```bash
# Clone and setup
git clone https://github.com/dip-develop/flutter-simple-location.git
cd flutter-simple-location
melos bootstrap

# Run tests and analysis
melos run test
melos run analyze
```

### Community

- 🐛 [Report bugs](https://github.com/dip-develop/flutter-simple-location/issues/new?template=bug_report.yml)
- ✨ [Request features](https://github.com/dip-develop/flutter-simple-location/issues/new?template=feature_request.yml)  
- ❓ [Ask questions](https://github.com/dip-develop/flutter-simple-location/issues/new?template=question.yml)
- 💬 [Discussions](https://github.com/dip-develop/flutter-simple-location/discussions)

## 📄 License

MIT License - Copyright 2025 DIP Dev

See [LICENSE](LICENSE) for details.

---

<div align="center">

**Made with ❤️ for the Flutter community**

[🐛 Report Bug](https://github.com/dip-develop/flutter-simple-location/issues/new?template=bug_report.yml) • [✨ Request Feature](https://github.com/dip-develop/flutter-simple-location/issues/new?template=feature_request.yml) • [❓ Ask Question](https://github.com/dip-develop/flutter-simple-location/issues/new?template=question.yml) • [💬 Discussions](https://github.com/dip-develop/flutter-simple-location/discussions)

</div>
