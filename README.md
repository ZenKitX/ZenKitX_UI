# ZenUIKit

A beautiful Neumorphic UI component library with Zen-inspired design for Flutter applications.

[![pub package](https://img.shields.io/pub/v/zen_ui_kit.svg)](https://pub.dev/packages/zen_ui_kit)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## ✨ Features

- 🎨 **Zen-inspired Design**: Beautiful color palettes inspired by sand gardens and bamboo forests
- 🌓 **Light/Dark Themes**: Seamless theme switching with InheritedWidget pattern
- ✨ **Neumorphic Effects**: Soft shadows and depth effects for modern UI
- 🎭 **Smooth Animations**: Fluid transitions and press effects
- 🎯 **Easy to Use**: Simple API with sensible defaults
- 📦 **Zero Dependencies**: Pure Flutter implementation
- 🏗️ **Best Practices**: InheritedWidget theme system, immutable data, type safety

## 📦 Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  zen_ui_kit: ^0.2.0
```

Then run:

```bash
flutter pub get
```

## 🚀 Quick Start

### 1. Wrap Your App with ZenTheme

```dart
import 'package:flutter/material.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ZenTheme(
      data: ZenThemeData.light(),
      child: MaterialApp(
        title: 'ZenUIKit Demo',
        home: const HomePage(),
      ),
    );
  }
}
```

### 2. Access Theme in Your Widgets

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ZenTheme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colors.background,
      body: Center(
        child: Text(
          'Hello ZenUIKit',
          style: theme.typography.h1,
        ),
      ),
    );
  }
}
```

### 3. Use Zen Components

```dart
import 'package:zen_ui_kit/zen_ui_kit.dart';

// Zen Button
ZenButton(
  child: const Text('Click Me'),
  onTap: () => print('Button tapped!'),
  shape: ZenButtonShape.rectangle,
  style: ZenButtonStyle.normal,
);

// Zen Container
ZenContainer(
  width: 200,
  height: 100,
  padding: EdgeInsets.all(ZenSpacing.md),
  depth: ZenDepth.raised,
  child: const Text('Neumorphic Container'),
);

// Zen Display
ZenDisplay(
  primaryText: '123.45',
  secondaryText: '1 + 2 =',
  width: 300,
  height: 120,
  textAlign: TextAlign.right,
);
```

## 📚 Components

### ZenButton

A Neumorphic-style button with smooth press animation.

**Properties:**
- `child`: Widget to display inside the button
- `onTap`: Callback when button is tapped
- `shape`: Button shape (circle or rectangle)
- `style`: Button style (normal or accent)
- `width`, `height`: Button dimensions
- `backgroundColor`, `textColor`: Custom colors
- `enabled`: Whether the button is enabled
- `pressedScale`: Scale factor when pressed

**Example:**
```dart
ZenButton(
  child: const Icon(Icons.add),
  onTap: () {},
  shape: ZenButtonShape.circle,
  width: 60,
  height: 60,
);
```

### ZenContainer

A Neumorphic-style container with depth effects.

**Properties:**
- `child`: Widget to display inside the container
- `width`, `height`: Container dimensions
- `padding`, `margin`: Spacing
- `shape`: Container shape (circle, rectangle, or rounded rectangle)
- `depth`: Depth effect (flat, raised, or inset)
- `borderRadius`: Corner radius
- `backgroundColor`: Custom background color
- `intensity`: Shadow intensity (0.0 to 1.0)

**Example:**
```dart
ZenContainer(
  width: 200,
  height: 100,
  padding: const EdgeInsets.all(16),
  depth: ZenDepth.inset,
  child: const Text('Inset Container'),
);
```

### ZenDisplay

A Neumorphic-style display widget for showing text or numbers.

**Properties:**
- `primaryText`: Main text to display (required)
- `secondaryText`: Secondary text (optional)
- `width`, `height`: Display dimensions
- `padding`, `margin`: Spacing
- `borderRadius`: Corner radius
- `primaryTextStyle`, `secondaryTextStyle`: Custom text styles
- `textAlign`: Text alignment
- `backgroundColor`: Custom background color

**Example:**
```dart
ZenDisplay(
  primaryText: '42',
  secondaryText: 'The Answer',
  width: 300,
  height: 120,
  textAlign: TextAlign.center,
);
```

## 🎨 Theme System

### Using Pre-defined Themes

```dart
// Light theme
ZenTheme(
  data: ZenThemeData.light(),
  child: MyApp(),
)

// Dark theme
ZenTheme(
  data: ZenThemeData.dark(),
  child: MyApp(),
)
```

### Dynamic Theme Switching

```dart
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return ZenTheme(
      data: isDark ? ZenThemeData.dark() : ZenThemeData.light(),
      child: MaterialApp(
        home: Scaffold(
          body: ZenButton(
            child: Text('Toggle Theme'),
            onTap: () => setState(() => isDark = !isDark),
          ),
        ),
      ),
    );
  }
}
```

### Customizing Themes

```dart
// Custom color palette
final customTheme = ZenThemeData.light().copyWith(
  colors: ZenColors.sandGarden().copyWith(
    primary: Colors.blue,
    accent: Colors.teal,
  ),
);

ZenTheme(
  data: customTheme,
  child: MyApp(),
)
```

### Accessing Theme

```dart
@override
Widget build(BuildContext context) {
  final theme = ZenTheme.of(context);
  
  return Container(
    color: theme.colors.background,
    child: Text(
      'Hello',
      style: theme.typography.h1,
    ),
  );
}
```

### Color Palettes

**Sand Garden (Light Theme)**:
```dart
final colors = ZenColors.sandGarden();
colors.background  // #F5F0E8 - Warm sand tone
colors.textPrimary // #2C2416 - Ink black
colors.accent      // #7FA99B - Soft bamboo green
```

**Bamboo Forest (Dark Theme)**:
```dart
final colors = ZenColors.bambooForest();
colors.background  // #1A2421 - Deep bamboo green-gray
colors.textPrimary // #E8E6E3 - Moonlight color
colors.accent      // #9BC4BC - Light bamboo green
```

**Semantic Colors**:
```dart
colors.success  // Success green
colors.warning  // Warning orange
colors.error    // Error red
colors.info     // Info blue
```

### Typography

```dart
final theme = ZenTheme.of(context);

Text('Heading 1', style: theme.typography.h1);      // 32px, bold
Text('Heading 2', style: theme.typography.h2);      // 24px, bold
Text('Heading 3', style: theme.typography.h3);      // 20px, semibold
Text('Body 1', style: theme.typography.body1);      // 16px, regular
Text('Body 2', style: theme.typography.body2);      // 14px, regular
Text('Caption', style: theme.typography.caption);   // 12px, regular
Text('Button', style: theme.typography.button);     // 16px, medium
```

### Spacing

ZenUIKit follows the 8dp grid system:

```dart
ZenSpacing.xs    // 4dp
ZenSpacing.sm    // 8dp
ZenSpacing.md    // 16dp
ZenSpacing.lg    // 24dp
ZenSpacing.xl    // 32dp
ZenSpacing.xxl   // 48dp
ZenSpacing.xxxl  // 64dp

// Usage
Padding(
  padding: EdgeInsets.all(ZenSpacing.md),
  child: Text('Content'),
)
```

### Shadows

```dart
final theme = ZenTheme.of(context);

Container(
  decoration: BoxDecoration(
    boxShadow: theme.shadows.neumorphic,        // Normal neumorphic
    // or
    boxShadow: theme.shadows.neumorphicPressed, // Pressed state
    // or
    boxShadow: theme.shadows.neumorphicInset,   // Inset effect
    // or
    boxShadow: theme.shadows.elevated,          // Light elevation
  ),
)
```

## 🎭 Animations

All components include smooth animations:
- Press animations on buttons
- Smooth shadow transitions
- Configurable animation duration

```dart
ZenButton(
  child: const Text('Fast Animation'),
  animationDuration: const Duration(milliseconds: 100),
  pressedScale: 0.90,
  onTap: () {},
);
```

## 📖 Examples

Check out the [example](example/) directory for a complete demo app showcasing all components.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by Zen philosophy and Japanese aesthetics
- Color palette inspired by sand gardens (枯山水) and bamboo forests
- Neumorphic design principles

## 📮 Contact

- GitHub: [@ZenKitX](https://github.com/ZenKitX)
- Issues: [GitHub Issues](https://github.com/ZenKitX/ZenUIKit/issues)

---

Made with ❤️ and Zen
