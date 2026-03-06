/// ZenUIKit - A beautiful Neumorphic UI component library with Zen-inspired design
///
/// This library provides a collection of Neumorphic-style UI components
/// with smooth animations, light/dark theme support, and customizable styling.
///
/// ## Features
///
/// - 🎨 **Zen-inspired Design**: Beautiful color palettes inspired by sand gardens and bamboo forests
/// - 🌓 **Light/Dark Themes**: Seamless theme switching with carefully crafted colors
/// - ✨ **Neumorphic Effects**: Soft shadows and depth effects for modern UI
/// - 🎭 **Smooth Animations**: Fluid transitions and press effects
/// - 🎯 **Easy to Use**: Simple API with sensible defaults
/// - 📦 **Zero Dependencies**: Pure Flutter implementation
///
/// ## Quick Start
///
/// ```dart
/// import 'package:zen_ui_kit/zen_ui_kit.dart';
///
/// // Apply Zen theme to your app
/// MaterialApp(
///   home: ZenTheme(
///     data: ZenThemeData.light(),
///     child: MyHomePage(),
///   ),
/// );
///
/// // Use Zen components
/// ZenButton(
///   child: Text('Click Me'),
///   onTap: () => print('Tapped!'),
/// );
///
/// ZenContainer(
///   child: Text('Content'),
///   depth: ZenDepth.raised,
/// );
///
/// ZenDisplay(
///   primaryText: '123.45',
///   secondaryText: '1 + 2 =',
/// );
/// ```
///
/// ## Components
///
/// - [ZenButton]: Neumorphic button with press animation
/// - [ZenContainer]: Neumorphic container with depth effects
/// - [ZenDisplay]: Display widget for text/numbers with inset effect
///
/// ## Theme System
///
/// - [ZenTheme]: InheritedWidget for theme management
/// - [ZenThemeData]: Complete theme configuration
/// - [ZenColors]: Zen-inspired color palette
/// - [ZenTypography]: Typography system
/// - [ZenSpacing]: 8dp grid spacing system
/// - [ZenShadows]: Neumorphic shadow system
library;

// Theme System
export 'src/theme/zen_theme.dart';
export 'src/theme/zen_colors.dart';
export 'src/theme/zen_typography.dart';
export 'src/theme/zen_spacing.dart';
export 'src/theme/zen_shadows.dart';

// Components
export 'src/components/zen_button.dart';
export 'src/components/zen_container.dart';
export 'src/components/zen_display.dart';
