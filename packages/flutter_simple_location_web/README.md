# flutter_simple_location_web

> ⚠️ **ALPHA VERSION** - This package is in active development and not ready for production use.

Web implementation of [flutter_simple_location](https://github.com/dip-develop/flutter-simple-location).

## 🌐 Flutter Simple Location - Web Platform

This package provides the Web-specific implementation for Flutter Simple Location, a modern, lightweight GPS and location services plugin.

### Features

- 🎯 **Browser Geolocation API** - Integration with native browser location services
- 📍 **High Accuracy GPS** - Access to GPS through browser APIs when available
- ⚡ **Efficient Implementation** - Optimized for web performance and user privacy
- 🔧 **Seamless Integration** - Works automatically with the main flutter_simple_location package
- 🌐 **Cross-browser Support** - Works with modern web browsers (Chrome, Firefox, Safari, Edge)

### Usage

This package is automatically included when you add `flutter_simple_location` to your project. You don't need to add it directly.

```yaml
dependencies:
  flutter_simple_location: ^0.1.0-alpha.1
```

### Platform Support

- ✅ Chrome, Firefox, Safari, Edge (latest versions)
- ✅ Progressive Web Apps (PWA)
- ✅ HTTPS requirement for location access
- ✅ Mobile web browsers

### Development Status

🚧 **This package is currently in alpha development**. Features may change and the API is not yet stable. Not recommended for production use.

### Web-specific Notes

- Location access requires HTTPS in production
- Users must grant location permission through browser prompts
- Accuracy depends on available location sources (GPS, Wi-Fi, cell towers)

### Documentation

For complete documentation, examples, and usage instructions, see the main [flutter_simple_location documentation](https://github.com/dip-develop/flutter-simple-location#readme).

### Contributing

This package is part of the flutter_simple_location monorepo. Please report issues and contribute to the main repository.

### License

MIT License - see [LICENSE](LICENSE) file for details.
