# Contributing to Flutter Simple Location

Thank you for your interest in contributing to Flutter Simple Location! 🎉

⚠️ **Important**: This is an **ALPHA** version project and is not ready for production use. We welcome contributions, but please be aware that the API and architecture may change significantly.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Project Structure](#project-structure)
- [Contributing Guidelines](#contributing-guidelines)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Documentation](#documentation)

## 🤝 Code of Conduct

This project adheres to a [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code.

## 🚀 Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/your-username/flutter_simple_location.git
   cd flutter_simple_location
   ```
3. **Add the upstream remote**:
   ```bash
   git remote add upstream https://github.com/DipDev/flutter_simple_location.git
   ```

## 🛠️ Development Setup

This project uses a monorepo structure with Melos for management:

### Prerequisites

- **Flutter SDK**: >=3.32.0
- **Dart SDK**: ^3.9.2
- **Git**: Latest version

### Setup Commands

```bash
# Install Melos globally (if not already installed)
dart pub global activate melos

# Bootstrap the workspace (install dependencies)
melos bootstrap

# Run code generation (if needed)
melos run codegen

# Run tests across all packages
melos run test

# Run analysis across all packages
melos run analyze
```

## 📁 Project Structure

```
flutter_simple_location/
├── packages/
│   ├── flutter_simple_location/              # Main package
│   ├── flutter_simple_location_platform_interface/  # Platform interface
│   ├── flutter_simple_location_android/      # Android implementation
│   ├── flutter_simple_location_ios/          # iOS implementation
│   ├── flutter_simple_location_web/          # Web implementation
│   ├── flutter_simple_location_linux/        # Linux implementation
│   ├── flutter_simple_location_macos/        # macOS implementation
│   └── flutter_simple_location_windows/      # Windows implementation
├── example/                                   # Example app
├── docs/                                      # Documentation
├── melos.yaml                                 # Melos configuration
└── pubspec.yaml                              # Workspace configuration
```

## 📝 Contributing Guidelines

### Before You Start

1. **Check existing issues** and PRs to avoid duplication
2. **Create an issue** to discuss major changes before implementing
3. **Follow the project philosophy**: Focus on core location functionality, integrate with specialized packages

### Project Philosophy

Flutter Simple Location is designed to be:

- **Focused**: Core GPS/location functionality only
- **Integrated**: Works with specialized packages rather than duplicating functionality
- **Simple**: Clean, minimal API surface
- **Reliable**: Consistent behavior across platforms

**We integrate with, rather than replace:**

- `permission_handler` for permissions
- `workmanager`, `background_fetch`, `flutter_foreground_task` for background tasks

### Types of Contributions

We welcome:

- 🐛 **Bug fixes**
- ✨ **New platform support**
- 📚 **Documentation improvements**
- 🧪 **Test coverage improvements**
- 🔧 **Performance optimizations**
- 📱 **Example app enhancements**

We generally **don't accept**:

- Features that duplicate existing specialized packages
- Breaking changes without strong justification
- Platform-specific UI components
- Permission handling implementations
- Background task implementations

## 🔄 Pull Request Process

1. **Create a feature branch**:

   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following the coding standards

3. **Test your changes**:

   ```bash
   melos run test
   melos run analyze
   ```

4. **Update documentation** if needed

5. **Commit your changes** with clear messages:

   ```bash
   git commit -m "feat: add new location accuracy option"
   ```

6. **Push to your fork**:

   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request** using the template

### PR Requirements

- [ ] All tests pass
- [ ] Code follows project style guidelines
- [ ] Documentation is updated (if applicable)
- [ ] CHANGELOG.md is updated (for significant changes)
- [ ] PR template is filled out completely

## 🎨 Coding Standards

### Dart Code Style

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `dart format` for formatting
- Use `dart analyze` for static analysis
- Maximum line length: 80 characters

### Naming Conventions

- **Classes**: PascalCase (`LocationData`)
- **Methods/Variables**: camelCase (`getCurrentLocation`)
- **Constants**: SCREAMING_SNAKE_CASE (`DEFAULT_TIMEOUT`)
- **Files**: snake_case (`location_service.dart`)

### Documentation

- All public APIs must have dartdoc comments
- Include code examples for complex APIs
- Document platform-specific behavior
- Update README files when adding new features

## 🧪 Testing

### Running Tests

```bash
# Run all tests
melos run test

# Run tests for specific package
cd packages/flutter_simple_location
flutter test

# Run integration tests
melos run test:integration
```

### Test Requirements

- **Unit tests** for all public APIs
- **Integration tests** for platform implementations
- **Example app tests** for user-facing functionality
- **Minimum 80% code coverage** for new code

### Test Structure

```dart
void main() {
  group('LocationService', () {
    late LocationService service;

    setUp(() {
      service = LocationService();
    });

    test('should return current location', () async {
      // Test implementation
    });
  });
}
```

## 📚 Documentation

### Required Documentation

- **README.md** updates for new features
- **API documentation** (dartdoc comments)
- **CHANGELOG.md** entries for notable changes
- **Example code** demonstrating usage

### Documentation Style

- Use clear, concise language
- Include code examples
- Explain platform differences
- Link to related packages when appropriate

## 🚨 Reporting Issues

When reporting issues, please:

1. **Use the issue templates** provided
2. **Search existing issues** first
3. **Provide minimal reproduction** cases
4. **Include environment details** (Flutter version, platform, device)
5. **Add relevant logs** and error messages

## 🎯 Development Tips

### Debugging

```bash
# Run example app in debug mode
cd example
flutter run --debug

# Enable verbose logging
flutter run --verbose
```

### Platform-Specific Development

- **Android**: Use Android Studio for native debugging
- **iOS**: Use Xcode for native debugging
- **Web**: Use Chrome DevTools
- **Desktop**: Use platform-specific debuggers

## 🆘 Getting Help

- **GitHub Issues**: For bugs and feature requests
- **GitHub Discussions**: For questions and general discussion
- **Discord**: [Link to Discord server if available]

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to Flutter Simple Location! 🙏
