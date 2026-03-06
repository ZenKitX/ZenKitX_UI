# ZenUIKit Architecture

## Overview

ZenUIKit is a modern Flutter UI component library built with best practices and clean architecture. This document explains the design decisions, architecture patterns, and implementation details.

**Version**: 0.2.0  
**Last Updated**: 2026-03-06

---

## Design Philosophy

### Zen Principles

ZenUIKit is inspired by Zen philosophy and Japanese aesthetics:

1. **Minimalism (極簡)** - Remove unnecessary elements, keep only what matters
2. **Whitespace (留白)** - Give content room to breathe
3. **Natural (自然)** - Follow intuitive interaction patterns
4. **Balance (平衡)** - Harmonious visual elements

### Technical Principles

1. **Zero Dependencies** - Pure Flutter implementation
2. **Type Safety** - Leverage Dart's type system
3. **Performance** - Optimize for 60fps animations
4. **Testability** - Easy to test and maintain
5. **Extensibility** - Easy to customize and extend

---

## Architecture Overview

```
ZenUIKit
├── Theme System (InheritedWidget)
│   ├── ZenTheme
│   ├── ZenThemeData
│   ├── ZenColors
│   ├── ZenTypography
│   ├── ZenShadows
│   └── ZenSpacing
└── Components
    ├── ZenButton
    ├── ZenContainer
    └── ZenDisplay
```

---

## Theme System

### InheritedWidget Pattern

ZenUIKit uses Flutter's `InheritedWidget` for theme management, following the same pattern as Material and Cupertino themes.

**Benefits**:
- Efficient rebuilds (only dependent widgets rebuild)
- Type-safe theme access
- Automatic theme propagation
- Easy theme switching

**Implementation**:

```dart
class ZenTheme extends InheritedWidget {
  final ZenThemeData data;

  static ZenThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<ZenTheme>();
    return theme?.data ?? ZenThemeData.light();
  }

  @override
  bool updateShouldNotify(ZenTheme oldWidget) {
    return data != oldWidget.data;
  }
}
```

### Theme Data Structure

```dart
class ZenThemeData {
  final ZenColors colors;
  final ZenTypography typography;
  final ZenShadows shadows;
  final Brightness brightness;

  // Factory constructors
  factory ZenThemeData.light();
  factory ZenThemeData.dark();

  // Customization
  ZenThemeData copyWith({...});
}
```

**Design Decisions**:
- Immutable data classes (const constructors)
- Factory constructors for presets
- copyWith() for customization
- Equality support (== and hashCode)

---

## Color System

### Instance-Based Design

Colors are instance properties, not static, allowing multiple themes to coexist.

```dart
class ZenColors {
  // Semantic colors
  final Color primary;
  final Color secondary;
  final Color accent;

  // Surface colors
  final Color background;
  final Color surface;

  // Text colors
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;

  // Status colors
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  // Shadow colors
  final Color shadowDark;
  final Color shadowLight;

  // Factory constructors
  factory ZenColors.sandGarden();  // Light theme
  factory ZenColors.bambooForest(); // Dark theme
}
```

**Color Palettes**:

**Sand Garden (Light)**:
- Background: `#F5F0E8` - Warm sand tone
- Text: `#2C2416` - Ink black
- Accent: `#7FA99B` - Soft bamboo green

**Bamboo Forest (Dark)**:
- Background: `#1A2421` - Deep bamboo green-gray
- Text: `#E8E6E3` - Moonlight color
- Accent: `#9BC4BC` - Light bamboo green

---

## Typography System

### Text Style Hierarchy

```dart
class ZenTypography {
  final TextStyle h1;      // 32px, bold
  final TextStyle h2;      // 24px, bold
  final TextStyle h3;      // 20px, semibold
  final TextStyle body1;   // 16px, regular
  final TextStyle body2;   // 14px, regular
  final TextStyle caption; // 12px, regular
  final TextStyle button;  // 16px, medium
}
```

**Font**: System default (San Francisco on iOS, Roboto on Android)

**Design Decisions**:
- Use system fonts for better performance
- Clear hierarchy with size and weight
- Consistent line heights (1.5x)
- Accessible font sizes (minimum 12px)

---

## Shadow System

### Neumorphic Shadows

ZenUIKit uses soft shadows to create depth without harsh borders.

```dart
class ZenShadows {
  final ZenColors colors;

  List<BoxShadow> get neumorphic;        // Normal state
  List<BoxShadow> get neumorphicPressed; // Pressed state
  List<BoxShadow> get neumorphicInset;   // Inset effect
  List<BoxShadow> get elevated;          // Light elevation
  List<BoxShadow> get elevatedMedium;    // Medium elevation
  List<BoxShadow> get elevatedHigh;      // High elevation
}
```

**Shadow Structure**:
- Dual shadows (dark + light)
- Opposite offsets for depth
- Blur radius for softness
- Color-aware (uses theme colors)

**Example**:
```dart
neumorphic: [
  BoxShadow(
    color: colors.shadowDark,
    offset: Offset(8, 8),
    blurRadius: 16,
  ),
  BoxShadow(
    color: colors.shadowLight,
    offset: Offset(-8, -8),
    blurRadius: 16,
  ),
]
```

---

## Spacing System

### 8dp Grid System

ZenUIKit follows Material Design's 8dp grid system for consistent spacing.

```dart
class ZenSpacing {
  static const double xs = 4.0;    // 0.5x
  static const double sm = 8.0;    // 1x
  static const double md = 16.0;   // 2x
  static const double lg = 24.0;   // 3x
  static const double xl = 32.0;   // 4x
  static const double xxl = 48.0;  // 6x
  static const double xxxl = 64.0; // 8x
}
```

**Usage**:
```dart
Padding(
  padding: EdgeInsets.all(ZenSpacing.md),
  child: Text('Content'),
)
```

---

## Components

### Component Architecture

All components follow a consistent pattern:

1. **Stateful Widget** - For animations and interactions
2. **Theme Access** - Use `ZenTheme.of(context)`
3. **Customization** - Optional parameters with sensible defaults
4. **Type Safety** - Enums for options
5. **Animations** - Smooth transitions

### ZenButton

**Features**:
- Two shapes: circle, rectangle
- Two styles: normal, accent
- Press animation with scale effect
- Neumorphic shadows
- Disabled state support

**State Management**:
```dart
class _ZenButtonState extends State<ZenButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    widget.onTap?.call();
  }
}
```

**Animation**:
- Scale: 1.0 → 0.95 (configurable)
- Duration: 150ms
- Curve: easeInOut

### ZenContainer

**Features**:
- Three depths: flat, raised, inset
- Three shapes: circle, rectangle, rounded rectangle
- Configurable shadow intensity
- Custom background color

**Shadow Logic**:
```dart
List<BoxShadow> shadows;
switch (depth) {
  case ZenDepth.flat:
    shadows = [];
  case ZenDepth.raised:
    shadows = theme.shadows.neumorphic;
  case ZenDepth.inset:
    shadows = theme.shadows.neumorphicInset;
}
```

### ZenDisplay

**Features**:
- Primary and secondary text
- Inset neumorphic effect
- Text alignment options
- Optional cursor
- Custom text styles

**Layout**:
```dart
Column(
  crossAxisAlignment: alignment,
  children: [
    if (secondaryText != null)
      Text(secondaryText, style: secondaryStyle),
    Text(primaryText, style: primaryStyle),
  ],
)
```

---

## Performance Optimizations

### 1. InheritedWidget

Only widgets that depend on theme rebuild when theme changes.

```dart
final theme = ZenTheme.of(context); // Subscribes to theme
```

### 2. Const Constructors

All theme data uses const constructors to reduce allocations.

```dart
const ZenColors(...);
const ZenTypography(...);
```

### 3. Animation Controllers

Proper disposal of animation controllers to prevent memory leaks.

```dart
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

### 4. Cached Shadows

Shadow lists are computed once and reused.

```dart
List<BoxShadow> get neumorphic => [...]; // Getter, but could be cached
```

---

## Testing Strategy

### Unit Tests

Test individual classes and functions:
- Color equality
- Typography creation
- Shadow generation
- Spacing values

### Widget Tests

Test component rendering and interaction:
- Component renders correctly
- Tap interactions work
- State changes trigger rebuilds
- Custom properties apply

### Integration Tests

Test theme system integration:
- Theme propagation
- Theme switching
- Component theme usage

**Test Coverage Goal**: 80%+

---

## Extensibility

### Adding New Components

1. Create component file in `lib/src/components/`
2. Use `ZenTheme.of(context)` for theme access
3. Follow existing component patterns
4. Add tests in `test/`
5. Export in `lib/zen_ui_kit.dart`

**Example**:
```dart
class ZenCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = ZenTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colors.surface,
        boxShadow: theme.shadows.elevated,
      ),
      child: child,
    );
  }
}
```

### Adding New Themes

1. Create color palette in `ZenColors`
2. Add factory constructor
3. Update `ZenThemeData` factories if needed

**Example**:
```dart
factory ZenColors.cherryBlossom() {
  return ZenColors(
    primary: Color(0xFFFFB7C5),
    secondary: Color(0xFFFF8FA3),
    // ...
  );
}
```

### Customizing Existing Themes

Use `copyWith()` to modify themes:

```dart
final customTheme = ZenThemeData.light().copyWith(
  colors: ZenColors.sandGarden().copyWith(
    primary: Colors.blue,
    accent: Colors.teal,
  ),
);
```

---

## Best Practices

### 1. Always Use Theme System

```dart
// ✅ Good
final theme = ZenTheme.of(context);
Container(color: theme.colors.background);

// ❌ Bad
Container(color: Color(0xFFF5F0E8));
```

### 2. Use Spacing Constants

```dart
// ✅ Good
Padding(padding: EdgeInsets.all(ZenSpacing.md));

// ❌ Bad
Padding(padding: EdgeInsets.all(16));
```

### 3. Use Enums for Options

```dart
// ✅ Good
ZenButton(shape: ZenButtonShape.circle);

// ❌ Bad
ZenButton(isCircle: true);
```

### 4. Provide Sensible Defaults

```dart
// ✅ Good
final bgColor = backgroundColor ?? theme.colors.surface;

// ❌ Bad
final bgColor = backgroundColor!; // Requires user to provide
```

### 5. Make Components Testable

```dart
// ✅ Good
testWidgets('button renders', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: ZenTheme(
        data: ZenThemeData.light(),
        child: ZenButton(child: Text('Test'), onTap: () {}),
      ),
    ),
  );
  expect(find.text('Test'), findsOneWidget);
});
```

---

## Future Enhancements

### Short Term (v0.3.0)

- [ ] ZenCard component
- [ ] ZenInput component
- [ ] ZenSwitch component
- [ ] More animation options
- [ ] Haptic feedback integration

### Medium Term (v0.4.0)

- [ ] ZenDialog component
- [ ] ZenBottomSheet component
- [ ] ZenAppBar component
- [ ] Custom animation curves
- [ ] More theme variants

### Long Term (v1.0.0)

- [ ] Complete component library
- [ ] Accessibility improvements
- [ ] Performance benchmarks
- [ ] Internationalization support
- [ ] Comprehensive documentation

---

## Contributing

When contributing to ZenUIKit:

1. Follow existing architecture patterns
2. Write tests for new features
3. Update documentation
4. Follow Dart style guide
5. Keep dependencies at zero

---

## References

### Flutter Best Practices

- [InheritedWidget](https://api.flutter.dev/flutter/widgets/InheritedWidget-class.html)
- [Theme System](https://docs.flutter.dev/cookbook/design/themes)
- [Animation Best Practices](https://docs.flutter.dev/development/ui/animations)

### Design Inspiration

- Material Design 3
- Apple Human Interface Guidelines
- Neumorphism Design Trend
- Japanese Zen Aesthetics

---

**Document Version**: 1.0  
**Last Updated**: 2026-03-06  
**Maintainer**: ZenKitX Team
