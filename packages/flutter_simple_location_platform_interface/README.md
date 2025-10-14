# flutter_simple_location_platform_interface

> ⚠️ **ALPHA VERSION** - This package is in active development and not ready for production use.

Platform interface for [flutter_simple_location](https://github.com/dip-develop/flutter-simple-location).

## 🔧 Flutter Simple Location - Platform Interface

This package defines the common interface that all platform implementations of Flutter Simple Location must follow. It provides the shared API contract for GPS and location services across all supported platforms.

### Purpose

This package is used internally by platform-specific implementations and should not be added directly to your project. Instead, use the main `flutter_simple_location` package.

### Features

- 📋 **Common API Definition** - Shared interface for all platform implementations
- 🎯 **Type Safety** - Strongly typed location data structures
- 🔄 **Extensible Design** - Easy to extend for new platforms
- 📱 **Cross-platform** - Works with Android, iOS, Web, Linux, macOS, Windows

### Core Types

- `LocationData` - Represents GPS coordinates with timestamp and accuracy
- `LocationSettings` - Configuration for location requests
- `LocationAccuracy` - Accuracy levels from lowest to navigation-grade
- `FlutterSimpleLocationPlatform` - Base class for platform implementations

### Usage

This package is automatically included with the main plugin. Platform implementations extend `FlutterSimpleLocationPlatform` to provide native functionality.

```dart
// Platform implementations extend this base class
class MyPlatformImplementation extends FlutterSimpleLocationPlatform {
  @override
  Future<LocationData> getCurrentLocation({LocationSettings? settings}) {
    // Platform-specific implementation
  }
}
```

### Development Status

🚧 **This package is currently in alpha development**. The API may change and is not yet stable. Not recommended for production use.

### Documentation

For complete documentation and usage examples, see the main [flutter_simple_location documentation](https://github.com/dip-develop/flutter-simple-location#readme).

### Contributing

This package is part of the flutter_simple_location monorepo. Please report issues and contribute to the main repository.

### License

MIT License - see [LICENSE](LICENSE) file for details.
