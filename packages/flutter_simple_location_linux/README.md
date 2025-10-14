# flutter_simple_location_linux

> ⚠️ **ALPHA VERSION** - This package is in active development and not ready for production use.

Linux implementation of [flutter_simple_location](https://github.com/dip-develop/flutter-simple-location).

## 🐧 Flutter Simple Location - Linux Platform

This package provides the Linux-specific implementation for Flutter Simple Location, a modern, lightweight GPS and location services plugin.

### Features

- 🎯 **Native Linux Location Services** - Integration with GeoClue and systemd-networkd
- 📍 **GPS and Network Location** - Access to GPS hardware and network-based positioning
- ⚡ **Efficient Implementation** - Optimized for Linux desktop applications
- 🔧 **Seamless Integration** - Works automatically with the main flutter_simple_location package
- 🐧 **Distribution Support** - Compatible with major Linux distributions

### Usage

This package is automatically included when you add `flutter_simple_location` to your project. You don't need to add it directly.

```yaml
dependencies:
  flutter_simple_location: ^0.1.0-alpha.1
```

### Platform Support

- ✅ Modern Linux distributions
- ✅ Ubuntu, Debian, Fedora
- ✅ Other distributions with GeoClue support

### Development Status

🚧 **This package is currently in alpha development**. Features may change and the API is not yet stable. Not recommended for production use.

### Linux-specific Notes

- Requires GeoClue location service to be running
- May need additional permissions for GPS hardware access
- Network location works through Mozilla Location Service

### Documentation

For complete documentation, examples, and usage instructions, see the main [flutter_simple_location documentation](https://github.com/dip-develop/flutter-simple-location#readme).

### Contributing

This package is part of the flutter_simple_location monorepo. Please report issues and contribute to the main repository.

### License

MIT License - see [LICENSE](LICENSE) file for details.
