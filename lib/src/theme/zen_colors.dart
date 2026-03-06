import 'package:flutter/material.dart';

/// Zen-inspired color palette for light and dark themes
/// 
/// Provides two complete color schemes:
/// - Sand Garden (沙石庭院) - Light theme with warm sand tones
/// - Night Bamboo Forest (夜间竹林) - Dark theme with deep bamboo green-gray
/// 
/// Usage:
/// ```dart
/// final theme = ZenTheme.of(context);
/// Container(color: theme.colors.background);
/// ```
class ZenColors {
  /// Primary color
  final Color primary;

  /// Secondary color
  final Color secondary;

  /// Accent color
  final Color accent;

  /// Background color
  final Color background;

  /// Surface color (for cards, buttons, etc.)
  final Color surface;

  /// Primary text color
  final Color textPrimary;

  /// Secondary text color
  final Color textSecondary;

  /// Disabled text color
  final Color textDisabled;

  /// Success color
  final Color success;

  /// Warning color
  final Color warning;

  /// Error color
  final Color error;

  /// Info color
  final Color info;

  /// Dark shadow for neumorphic effect
  final Color shadowDark;

  /// Light shadow for neumorphic effect
  final Color shadowLight;

  const ZenColors({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.shadowDark,
    required this.shadowLight,
  });

  /// Sand Garden - Light theme
  /// 
  /// Warm sand background with ink text and bamboo green accents
  factory ZenColors.sandGarden() {
    return const ZenColors(
      primary: Color(0xFF7C9885), // Soft bamboo green
      secondary: Color(0xFFA8A49C), // Mist color
      accent: Color(0xFF7C9885), // Bamboo green
      background: Color(0xFFE8E4DC), // Warm sand
      surface: Color(0xFFE8E4DC), // Sand surface
      textPrimary: Color(0xFF3A3A3A), // Ink black
      textSecondary: Color(0xFF8B8680), // Gray-brown
      textDisabled: Color(0xFFC8C4BC), // Light gray-brown
      success: Color(0xFF7C9885), // Bamboo green
      warning: Color(0xFFD4A574), // Warm orange
      error: Color(0xFFB85C5C), // Soft red
      info: Color(0xFF6B8E9E), // Mist blue
      shadowDark: Color(0xFFC8C4BC), // Deep sand shadow
      shadowLight: Color(0xFFF5F2ED), // Light sand highlight
    );
  }

  /// Night Bamboo Forest - Dark theme
  /// 
  /// Deep bamboo green-gray background with moonlight text
  factory ZenColors.bambooForest() {
    return const ZenColors(
      primary: Color(0xFF8FA896), // Light bamboo green
      secondary: Color(0xFFA8A49C), // Mist color
      accent: Color(0xFF8FA896), // Light bamboo green
      background: Color(0xFF2B2D2A), // Deep bamboo green-gray
      surface: Color(0xFF2B2D2A), // Deep surface
      textPrimary: Color(0xFFE8E4DC), // Moonlight color
      textSecondary: Color(0xFFA8A49C), // Mist color
      textDisabled: Color(0xFF5A5C59), // Deep gray
      success: Color(0xFF8FA896), // Light bamboo green
      warning: Color(0xFFD4A574), // Warm orange
      error: Color(0xFFB85C5C), // Soft red
      info: Color(0xFF6B8E9E), // Mist blue
      shadowDark: Color(0xFF1C1E1B), // Deep night shadow
      shadowLight: Color(0xFF3A3D38), // Light bamboo green-gray highlight
    );
  }

  /// Copy with modifications
  ZenColors copyWith({
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? shadowDark,
    Color? shadowLight,
  }) {
    return ZenColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      shadowDark: shadowDark ?? this.shadowDark,
      shadowLight: shadowLight ?? this.shadowLight,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ZenColors &&
        other.primary == primary &&
        other.secondary == secondary &&
        other.accent == accent &&
        other.background == background &&
        other.surface == surface &&
        other.textPrimary == textPrimary &&
        other.textSecondary == textSecondary &&
        other.textDisabled == textDisabled &&
        other.success == success &&
        other.warning == warning &&
        other.error == error &&
        other.info == info &&
        other.shadowDark == shadowDark &&
        other.shadowLight == shadowLight;
  }

  @override
  int get hashCode {
    return Object.hash(
      primary,
      secondary,
      accent,
      background,
      surface,
      textPrimary,
      textSecondary,
      textDisabled,
      success,
      warning,
      error,
      info,
      shadowDark,
      shadowLight,
    );
  }
}
