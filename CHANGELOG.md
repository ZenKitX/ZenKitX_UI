# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - 2026-03-06

### Added

- **InheritedWidget Theme System** - Complete rewrite using Flutter best practices
  - `ZenTheme` - InheritedWidget for theme propagation
  - `ZenThemeData` - Immutable theme configuration
  - `ZenTheme.of(context)` - Type-safe theme access
- **Complete Color System** - Instance-based colors with semantic naming
  - `ZenColors.sandGarden()` - Light theme color palette
  - `ZenColors.bambooForest()` - Dark theme color palette
  - Semantic colors: primary, secondary, accent, success, warning, error, info
  - Text colors: textPrimary, textSecondary, textDisabled
  - Shadow colors: shadowDark, shadowLight
  - `copyWith()` support for customization
- **Typography System** - Complete text style hierarchy
  - `ZenTypography` with h1, h2, h3, body1, body2, caption, button styles
  - Consistent sizing and weights
  - Theme-aware text colors
- **Shadow System** - Comprehensive shadow effects
  - `ZenShadows` with multiple shadow types
  - Neumorphic shadows (normal, pressed, inset)
  - Elevated shadows (light, medium, high)
  - Color-aware shadows using theme colors
- **Spacing System** - 8dp grid system
  - `ZenSpacing` with xs, sm, md, lg, xl, xxl, xxxl constants
  - Consistent spacing across components
- **Example App** - Complete demo application
  - Showcases all components
  - Theme switching demonstration
  - Interactive examples
- **Comprehensive Tests** - Expanded test coverage
  - Component tests (ZenButton, ZenContainer, ZenDisplay)
  - Theme system tests
  - Color, typography, shadow, spacing tests
  - 30+ test cases
- **Documentation** - Complete architecture documentation
  - `ARCHITECTURE.md` - Detailed architecture guide
  - `REFACTORING_COMPLETE.md` - Refactoring summary
  - `IMPROVEMENTS.md` - Improvement plan
  - Updated README with v0.2.0 API

### Changed

- **BREAKING**: Removed static color properties from `ZenColors`
  - Old: `ZenColors.lightBackground`
  - New: `ZenTheme.of(context).colors.background`
- **BREAKING**: Components now require `ZenTheme` wrapper
  - Must wrap app with `ZenTheme(data: ZenThemeData.light(), child: ...)`
- **BREAKING**: Removed `ZenTheme.light` and `ZenTheme.dark` ThemeData
  - Old: `MaterialApp(theme: ZenTheme.light)`
  - New: `ZenTheme(data: ZenThemeData.light(), child: MaterialApp(...))`
- **BREAKING**: Removed `ZenTextStyles` static class
  - Replaced by `ZenTypography` instance class
  - Access via `ZenTheme.of(context).typography`
- All components refactored to use `ZenTheme.of(context)`
  - `ZenButton` uses theme colors and shadows
  - `ZenContainer` uses theme colors and shadows
  - `ZenDisplay` uses theme colors and typography
- Improved component customization with theme-aware defaults

### Removed

- Static color properties from `ZenColors`
- `ZenTextStyles` static class
- `ZenTheme.light` and `ZenTheme.dark` ThemeData

### Fixed

- Theme consistency across components
- Performance improvements with InheritedWidget
- Type safety with proper theme access

### Migration Guide

**Before (v0.1.0)**:
```dart
MaterialApp(
  theme: ZenTheme.light,
  home: Scaffold(
    body: Container(
      color: ZenColors.lightBackground,
      child: Text('Hello', style: ZenTextStyles.bodyLarge),
    ),
  ),
)
```

**After (v0.2.0)**:
```dart
ZenTheme(
  data: ZenThemeData.light(),
  child: MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) {
          final theme = ZenTheme.of(context);
          return Container(
            color: theme.colors.background,
            child: Text('Hello', style: theme.typography.body1),
          );
        },
      ),
    ),
  ),
)
```

---

## [0.1.0] - 2026-03-06

### Added

- Initial release of ZenUIKit
- `ZenButton` component with neumorphic design
  - Support for circular and rectangular shapes
  - Normal and accent style variants
  - Smooth press animations
  - Customizable colors and sizes
- `ZenContainer` component with depth effects
  - Support for flat, raised, and inset depths
  - Multiple shape options (circle, rectangle, rounded rectangle)
  - Configurable shadow intensity
- `ZenDisplay` component for text/number display
  - Inset neumorphic effect
  - Support for primary and secondary text
  - Customizable text alignment
- `ZenTheme` with pre-configured light and dark themes
  - Zen-inspired color palettes
  - Sand garden theme for light mode
  - Bamboo forest theme for dark mode
- `ZenColors` with comprehensive color definitions
  - Light and dark theme colors
  - Accent colors
  - Semantic colors (success, warning, error, info)
- `ZenTextStyles` with typography system
  - Display, headline, body, and label styles
  - Helper methods for applying theme colors
- Comprehensive documentation
  - README with usage examples
  - API documentation
  - Component examples

### Features

- Zero external dependencies (pure Flutter)
- Full light/dark theme support
- Smooth animations and transitions
- Highly customizable components
- Type-safe API with enums
- Accessibility support

### Design Philosophy

- Inspired by Zen philosophy and Japanese aesthetics
- Neumorphic design with soft shadows
- Minimalist and calming user experience
- Attention to detail in animations and transitions

---

## Future Plans

### [0.3.0] - Planned

- `ZenCard` component
- `ZenInput` component
- `ZenSwitch` component
- More animation options
- Haptic feedback integration

### [0.4.0] - Planned

- `ZenDialog` component
- `ZenBottomSheet` component
- `ZenAppBar` component
- Custom animation curves
- More theme variants

### [1.0.0] - Planned

- Stable API
- Complete component library
- Comprehensive testing
- Performance optimizations
- Accessibility improvements

---

[0.2.0]: https://github.com/ZenKitX/ZenUIKit/releases/tag/v0.2.0
[0.1.0]: https://github.com/ZenKitX/ZenUIKit/releases/tag/v0.1.0
