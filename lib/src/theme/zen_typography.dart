import 'package:flutter/material.dart';

/// Zen-inspired typography system
/// 
/// Provides complete text style hierarchy following Zen design principles:
/// - Clean, readable fonts
/// - Appropriate spacing and sizing
/// - Consistent weight hierarchy
class ZenTypography {
  /// Display 1 - Largest heading
  final TextStyle h1;

  /// Display 2 - Secondary heading
  final TextStyle h2;

  /// Display 3 - Tertiary heading
  final TextStyle h3;

  /// Body 1 - Primary body text
  final TextStyle body1;

  /// Body 2 - Secondary body text
  final TextStyle body2;

  /// Caption - Small text
  final TextStyle caption;

  /// Button text
  final TextStyle button;

  const ZenTypography({
    required this.h1,
    required this.h2,
    required this.h3,
    required this.body1,
    required this.body2,
    required this.caption,
    required this.button,
  });

  /// Standard typography system
  factory ZenTypography.standard({required Color textColor}) {
    return ZenTypography(
      h1: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w300,
        color: textColor,
        letterSpacing: -1,
        height: 1.2,
      ),
      h2: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w300,
        color: textColor,
        letterSpacing: -0.5,
        height: 1.2,
      ),
      h3: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: textColor,
        letterSpacing: -0.5,
        height: 1.3,
      ),
      body1: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: textColor,
        height: 1.4,
      ),
      body2: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: textColor,
        height: 1.5,
      ),
      caption: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textColor,
        height: 1.4,
      ),
      button: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: textColor,
        letterSpacing: 0.5,
      ),
    );
  }

  /// Copy with modifications
  ZenTypography copyWith({
    TextStyle? h1,
    TextStyle? h2,
    TextStyle? h3,
    TextStyle? body1,
    TextStyle? body2,
    TextStyle? caption,
    TextStyle? button,
  }) {
    return ZenTypography(
      h1: h1 ?? this.h1,
      h2: h2 ?? this.h2,
      h3: h3 ?? this.h3,
      body1: body1 ?? this.body1,
      body2: body2 ?? this.body2,
      caption: caption ?? this.caption,
      button: button ?? this.button,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ZenTypography &&
        other.h1 == h1 &&
        other.h2 == h2 &&
        other.h3 == h3 &&
        other.body1 == body1 &&
        other.body2 == body2 &&
        other.caption == caption &&
        other.button == button;
  }

  @override
  int get hashCode {
    return Object.hash(h1, h2, h3, body1, body2, caption, button);
  }
}
