# Flutter Simple Location Development Guide

This guide explains how to work with the Flutter Simple Location monorepo.

## Architecture

This is a federated Flutter plugin with the following architecture:

```
flutter_simple_location/
├── packages/
│   ├── flutter_simple_location/                    # Main app-facing package
│   ├── flutter_simple_location_platform_interface/ # Common interface
│   ├── flutter_simple_location_android/            # Android implementation
│   ├── flutter_simple_location_ios/                # iOS implementation
│   ├── flutter_simple_location_web/                # Web implementation
│   ├── flutter_simple_location_linux/              # Linux implementation
│   └── flutter_simple_location_macos/              # macOS implementation
├── example/                                         # Example app
├── docs/                                           # Documentation
├── melos.yaml                                      # Monorepo configuration
└── pubspec.yaml                                    # Workspace dependencies
```

## Prerequisites

1. **Flutter SDK**: Install the latest stable version
2. **Melos**: Install globally using `dart pub global activate melos`
3. **Git**: For version control

## Getting Started

1. **Clone the repository**:

   ```bash
   git clone https://github.com/dip-develop/flutter-simple-location.git
   cd flutter-simple-location
   ```

2. **Initialize the workspace**:

   ```bash
   # Initialize pub workspace (preferred)
   flutter pub get

   # Bootstrap with melos for additional features
   melos bootstrap
   ```

3. **Run the example app**:
   ```bash
   cd example
   flutter run
   ```

## Development Workflow

### Available Melos Scripts

```bash
# Get dependencies for all packages
melos run get:all

# Run tests for all packages
melos run test:all

# Format code in all packages
melos run format

# Analyze code in all packages
melos run analyze

# Clean all packages
melos run clean:all

# Run pub upgrade in all packages
melos run upgrade

# Apply dart fixes in all packages
melos run fix

# Generate coverage reports
melos run coverage
```

### Working with Individual Packages

You can also work with individual packages:

```bash
# Work on the main package
cd packages/flutter_simple_location
flutter test

# Work on Android implementation
cd packages/flutter_simple_location_android
flutter test

# Work on the platform interface
cd packages/flutter_simple_location_platform_interface
dart test
```

## Adding a New Platform

To add support for a new platform (e.g., Windows):

1. **Create the package**:

   ```bash
   flutter create --template=plugin --platforms=windows packages/flutter_simple_location_windows
   ```

2. **Update the main package's pubspec.yaml** to include the new platform:

   ```yaml
   dependencies:
     flutter_simple_location_windows:
       path: ../flutter_simple_location_windows

   flutter:
     plugin:
       platforms:
         windows:
           default_package: flutter_simple_location_windows
   ```

3. **Implement the platform interface** in the new package
4. **Add tests** for the new platform
5. **Update documentation**

## Publishing

### Preparing for Release

1. **Update versions** using Melos:

   ```bash
   melos version
   ```

2. **Update changelogs** - Melos will generate these automatically

3. **Remove `publish_to: none`** from all pubspec.yaml files

4. **Run all checks**:
   ```bash
   melos run analyze
   melos run test:all
   melos run format
   ```

### Publishing to pub.dev

```bash
# Publish all packages
melos publish
```

## Testing

### Running Tests

```bash
# Run all tests
melos run test:all

# Run tests for a specific package
cd packages/flutter_simple_location
flutter test

# Run tests with coverage
melos run test:all --coverage
```

### Integration Tests

The example app includes integration tests:

```bash
cd example
flutter test integration_test/
```

## Code Style

This project follows the official Dart style guide:

- Use `dart format` to format code
- Use `dart analyze` to check for issues
- Follow the naming conventions in the existing code

## Platform-Specific Notes

### Android

- Minimum SDK version: 16
- Requires location permissions in AndroidManifest.xml
- Uses Kotlin for native implementation

### iOS

- Minimum deployment target: 9.0
- Requires location usage descriptions in Info.plist
- Uses Swift for native implementation

### Web

- Uses the Geolocation API
- Requires HTTPS for production
- May require user permission prompts

### Linux/macOS

- May require additional permissions
- Native implementations using platform-specific APIs

## Troubleshooting

### Common Issues

1. **Melos command not found**:

   ```bash
   dart pub global activate melos
   export PATH="$PATH":"$HOME/.pub-cache/bin"
   ```

2. **Package resolution issues**:

   ```bash
   melos clean
   melos bootstrap
   ```

3. **IDE not recognizing packages**:
   - Restart your IDE
   - Run `melos bootstrap` again
   - Check that all packages have valid pubspec.yaml files

### Getting Help

- Check the [GitHub Issues](https://github.com/dip-develop/flutter-simple-location/issues)
- Read the [Flutter plugin development guide](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
- Consult the [Melos documentation](https://melos.invertase.dev/)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for your changes
5. Run `melos run analyze` and `melos run test:all`
6. Submit a pull request

Please ensure all tests pass and follow the existing code style.
