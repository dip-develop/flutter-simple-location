# Workspace Architecture

This document describes the monorepo architecture using Pub Workspaces and Melos.

## Overview

Flutter Simple Location uses a hybrid approach combining:

- **Pub Workspaces**: Native Dart/Flutter workspace support (Flutter 3.32+)
- **Melos**: Advanced monorepo tooling and scripts
- **VS Code Workspace**: Multi-root workspace for development

## Pub Workspaces Configuration

### Root Workspace (`pubspec.yaml`)

```yaml
name: flutter_simple_location_workspace
workspace:
  - packages/flutter_simple_location
  - packages/flutter_simple_location_platform_interface
  - packages/flutter_simple_location_android
  - packages/flutter_simple_location_ios
  - packages/flutter_simple_location_web
  - packages/flutter_simple_location_linux
  - packages/flutter_simple_location_macos
  - example
```

### Package Configuration

Each package includes:

```yaml
name: package_name
resolution: workspace
environment:
  flutter: ">=3.32.0"
```

## Dependency Resolution

### Workspace Dependencies

Packages reference each other using semantic versions:

```yaml
dependencies:
  flutter_simple_location_platform_interface: ^0.0.1
```

The workspace resolver automatically maps these to local packages.

### Benefits

1. **Automatic Resolution**: No need for path dependencies
2. **Version Consistency**: Enforced semantic versioning
3. **IDE Support**: Better tooling integration
4. **CI/CD Ready**: Simplified publishing workflow

## Melos Integration

### Scripts Available

- `melos run test:all` - Run all tests
- `melos run analyze` - Analyze all packages
- `melos run format` - Format all packages
- `melos version` - Version and changelog management
- `melos publish` - Publish to pub.dev

### Bootstrap Process

1. `flutter pub get` - Initialize workspace
2. `melos bootstrap` - Additional melos features

## Development Workflow

### Adding New Packages

1. Create package in `packages/` directory
2. Add to root `pubspec.yaml` workspace list
3. Add `resolution: workspace` to package
4. Reference by version in dependents
5. Run `flutter pub get` to update resolution

### Version Management

```bash
# Update versions across packages
melos version

# This updates:
# - Package versions
# - Dependency references
# - Changelogs
# - Git tags
```

### Publishing

```bash
# Publish all packages
melos publish

# The workspace ensures:
# - Correct dependency versions
# - Proper resolution for pub.dev
# - Consistent versioning
```

## VS Code Integration

The `.code-workspace` file provides:

- Multi-root folder structure
- Package-specific tasks
- Unified debugging
- Shared settings

## Migration Benefits

From path dependencies to workspace resolution:

- ✅ No more `pubspec_overrides.yaml`
- ✅ Consistent dependency resolution
- ✅ Better IDE support
- ✅ Simplified CI/CD
- ✅ Pub.dev compatible versioning
- ✅ Native Flutter tooling support

## Requirements

- **Flutter**: 3.32.0 or higher
- **Dart SDK**: 3.9.2 or higher
- **Melos**: 7.0.0 or higher (optional but recommended)

## File Structure

```
flutter_simple_location/
├── pubspec.yaml                 # Root workspace configuration
├── melos.yaml                   # Melos configuration
├── flutter_simple_location.code-workspace  # VS Code workspace
├── packages/                    # All packages with resolution: workspace
└── example/                     # Example app with resolution: workspace
```
