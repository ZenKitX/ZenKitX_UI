# Migration Guide: v0.1.x to v0.2.0

## Overview

Version 0.2.0 introduces a major architectural change, simplifying the API by removing the built-in theme system. This guide will help you migrate your existing code.

## What Changed

### Removed Components
- `ZenTheme` - InheritedWidget theme wrapper
- `ZenThemeData` - Theme configuration class
- `ZenColors` - Predefined color schemes

### API Changes
All components now require explicit color parameters instead of inheriting from theme:
- `ZenButton`
- `ZenContainer`
- `ZenDisplay`

## Migration Steps

### Before (v0.1.x)

```dart
import 'package:zen_ui_kit/zen_ui_kit.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ZenTheme(
        data: ZenThemeData.light(),
        child: Scaffold(
          body: Center(
            child: Column(
              children: [
                ZenButton(
                  child: Text('Click Me'),
                  onTap: () {},
                ),
                ZenContainer(
                  child: Text('Content'),
                  depth: ZenDepth.raised,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### After (v0.2.0)

```dart
import 'package:zen_ui_kit/zen_ui_kit.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              ZenButton(
                backgroundColor: Colors.grey[300]!,
                shadowLight: Colors.white,
                shadowDark: Colors.grey[400]!,
                child: Text('Click Me'),
                onTap: () {},
              ),
              ZenContainer(
                backgroundColor: Colors.grey[300]!,
                shadowLight: Colors.white,
                shadowDark: Colors.grey[400]!,
                child: Text('Content'),
                depth: ZenDepth.raised,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Component-Specific Changes

### ZenButton

**Required Parameters:**
- `backgroundColor` - Background color (previously optional, inherited from theme)

**Conditional Parameters:**
- `shadowLight` - Required for `ZenButtonStyle.normal` (default)
- `shadowDark` - Required for `ZenButtonStyle.normal` (default)
- Not required for `ZenButtonStyle.accent`

**Example:**

```dart
// Normal style (requires shadows)
ZenButton(
  backgroundColor: Colors.grey[300]!,
  shadowLight: Colors.white,
  shadowDark: Colors.grey[400]!,
  child: Text('Normal'),
  onTap: () {},
)

// Accent style (no shadows needed)
ZenButton(
  backgroundColor: Colors.blue,
  style: ZenButtonStyle.accent,
  child: Text('Accent'),
  onTap: () {},
)
```

### ZenContainer

**Required Parameters:**
- `backgroundColor` - Background color (previously optional, inherited from theme)

**Conditional Parameters:**
- `shadowLight` - Required for `ZenDepth.raised` and `ZenDepth.inset`
- `shadowDark` - Required for `ZenDepth.raised` and `ZenDepth.inset`
- Not required for `ZenDepth.flat`

**Example:**

```dart
// Raised depth (requires shadows)
ZenContainer(
  backgroundColor: Colors.grey[300]!,
  shadowLight: Colors.white,
  shadowDark: Colors.grey[400]!,
  depth: ZenDepth.raised,
  child: Text('Raised'),
)

// Flat depth (no shadows needed)
ZenContainer(
  backgroundColor: Colors.grey[300]!,
  depth: ZenDepth.flat,
  child: Text('Flat'),
)
```

### ZenDisplay

**Required Parameters:**
- `backgroundColor` - Background color (previously optional, inherited from theme)
- `shadowLight` - Light shadow color
- `shadowDark` - Dark shadow color

**Example:**

```dart
ZenDisplay(
  backgroundColor: Colors.grey[300]!,
  shadowLight: Colors.white,
  shadowDark: Colors.grey[400]!,
  child: Text('42'),
)
```

## Managing Colors in Your App

Since the theme system is removed, you have several options for managing colors:

### Option 1: Define Color Constants

```dart
class ZenColors {
  static final background = Colors.grey[300]!;
  static final shadowLight = Colors.white;
  static final shadowDark = Colors.grey[400]!;
}

// Usage
ZenButton(
  backgroundColor: ZenColors.background,
  shadowLight: ZenColors.shadowLight,
  shadowDark: ZenColors.shadowDark,
  child: Text('Button'),
  onTap: () {},
)
```

### Option 2: Create Custom Wrapper Widgets

```dart
class MyZenButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final ZenButtonShape shape;
  final ZenButtonStyle style;

  const MyZenButton({
    super.key,
    required this.child,
    this.onTap,
    this.shape = ZenButtonShape.circle,
    this.style = ZenButtonStyle.normal,
  });

  @override
  Widget build(BuildContext context) {
    return ZenButton(
      backgroundColor: Colors.grey[300]!,
      shadowLight: Colors.white,
      shadowDark: Colors.grey[400]!,
      shape: shape,
      style: style,
      onTap: onTap,
      child: child,
    );
  }
}
```

### Option 3: Use ZenThemeKit (Coming Soon)

For applications requiring comprehensive theme management, a separate `zen_theme_kit` package will be available:

```dart
import 'package:zen_theme_kit/zen_theme_kit.dart';

ZenTheme(
  data: ZenThemeData.sandGarden(),
  child: MyApp(),
);
```

## Benefits of the New API

1. **Simpler Architecture** - No InheritedWidget overhead
2. **More Flexible** - Each component can have independent colors
3. **Explicit Dependencies** - No hidden context lookups
4. **Better Performance** - Reduced widget tree depth
5. **Easier Testing** - No theme wrapper required in tests

## Breaking Changes Summary

- ❌ `ZenTheme` widget removed
- ❌ `ZenThemeData` class removed
- ❌ `ZenColors` predefined schemes removed
- ✅ All components require explicit `backgroundColor`
- ✅ Shadow colors required for neumorphic effects
- ✅ Compile-time parameter validation with assertions

## Need Help?

If you encounter issues during migration:
- Check the [API documentation](API.md)
- Review the [example app](../example/lib/main.dart)
- Open an issue on [GitHub](https://github.com/ZenKitX/ZenUIKit/issues)

## Version History

- **v0.2.0** - Removed theme system, simplified API
- **v0.1.x** - Initial release with InheritedWidget theme system
