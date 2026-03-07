/// ZenUIKit - A beautiful Neumorphic UI component library with Zen-inspired design
///
/// This library provides a collection of Neumorphic-style UI components
/// with smooth animations and customizable styling.
///
/// ## Features
///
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
/// // Use Zen components with custom colors
/// ZenButton(
///   backgroundColor: Colors.grey[300]!,
///   shadowDark: Colors.grey[400]!,
///   shadowLight: Colors.white,
///   child: Text('Click Me'),
///   onTap: () => print('Tapped!'),
/// );
///
/// ZenContainer(
///   backgroundColor: Colors.grey[300]!,
///   shadowDark: Colors.grey[400]!,
///   shadowLight: Colors.white,
///   child: Text('Content'),
///   depth: ZenDepth.raised,
/// );
/// ```
///
/// ## Components
///
/// - [ZenButton]: Neumorphic button with press animation
/// - [ZenContainer]: Neumorphic container with depth effects
/// - [ZenDisplay]: Display widget for text/numbers with inset effect
///
/// ## Utilities
///
/// - [ZenTypography]: Typography system
/// - [ZenSpacing]: 8dp grid spacing system
/// - [ZenShadows]: Neumorphic shadow system
///
/// ## Theme Integration
///
/// For complete theme management, use ZenThemeKit package:
/// ```dart
/// import 'package:zen_theme_kit/zen_theme_kit.dart';
/// 
/// ZenTheme(
///   data: ZenThemeData.sandGarden(),
///   child: MyApp(),
/// );
/// ```
library;

// Utilities
export 'src/theme/zen_typography.dart';
export 'src/theme/zen_spacing.dart';
export 'src/theme/zen_shadows.dart';

// Components
export 'src/components/zen_button.dart';
export 'src/components/zen_container.dart';
export 'src/components/zen_display.dart';
