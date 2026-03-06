import 'package:flutter/material.dart';
import 'zen_colors.dart';
import 'zen_typography.dart';
import 'zen_shadows.dart';

/// Zen Theme System
/// 
/// Provides complete theme configuration using InheritedWidget pattern.
/// 
/// Usage:
/// ```dart
/// MaterialApp(
///   home: ZenTheme(
///     data: ZenThemeData.light(),
///     child: MyApp(),
///   ),
/// )
/// ```
class ZenTheme extends InheritedWidget {
  /// Theme data
  final ZenThemeData data;

  const ZenTheme({
    super.key,
    required this.data,
    required super.child,
  });

  /// Get theme data from context
  /// 
  /// Usage:
  /// ```dart
  /// final theme = ZenTheme.of(context);
  /// final color = theme.colors.primary;
  /// ```
  static ZenThemeData of(BuildContext context) {
    final ZenTheme? theme =
        context.dependOnInheritedWidgetOfExactType<ZenTheme>();
    return theme?.data ?? ZenThemeData.light();
  }

  @override
  bool updateShouldNotify(ZenTheme oldWidget) {
    return data != oldWidget.data;
  }
}

/// Zen Theme Data
/// 
/// Contains all theme configuration including colors, typography, and shadows.
class ZenThemeData {
  /// Color configuration
  final ZenColors colors;

  /// Typography configuration
  final ZenTypography typography;

  /// Shadow configuration
  final ZenShadows shadows;

  /// Brightness mode
  final Brightness brightness;

  const ZenThemeData({
    required this.colors,
    required this.typography,
    required this.shadows,
    required this.brightness,
  });

  /// Light theme - Sand Garden
  factory ZenThemeData.light() {
    final colors = ZenColors.sandGarden();
    return ZenThemeData(
      colors: colors,
      typography: ZenTypography.standard(textColor: colors.textPrimary),
      shadows: ZenShadows(colors: colors),
      brightness: Brightness.light,
    );
  }

  /// Dark theme - Night Bamboo Forest
  factory ZenThemeData.dark() {
    final colors = ZenColors.bambooForest();
    return ZenThemeData(
      colors: colors,
      typography: ZenTypography.standard(textColor: colors.textPrimary),
      shadows: ZenShadows(colors: colors),
      brightness: Brightness.dark,
    );
  }

  /// Copy with modifications
  ZenThemeData copyWith({
    ZenColors? colors,
    ZenTypography? typography,
    ZenShadows? shadows,
    Brightness? brightness,
  }) {
    return ZenThemeData(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      shadows: shadows ?? this.shadows,
      brightness: brightness ?? this.brightness,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ZenThemeData &&
        other.colors == colors &&
        other.typography == typography &&
        other.brightness == brightness;
  }

  @override
  int get hashCode {
    return Object.hash(colors, typography, brightness);
  }
}
