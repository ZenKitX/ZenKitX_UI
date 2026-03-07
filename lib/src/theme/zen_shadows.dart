import 'package:flutter/material.dart';

/// Zen-inspired shadow system for Neumorphic effects
/// 
/// Provides various shadow configurations for different visual effects:
/// - Neumorphic: Soft dual shadows for raised surfaces
/// - Pressed: Inner shadows for pressed state
/// - Inset: Inner shadows for recessed surfaces
/// - Elevated: Traditional drop shadows
class ZenShadows {
  /// Dark shadow color
  final Color shadowDark;
  
  /// Light shadow color
  final Color shadowLight;

  const ZenShadows({
    required this.shadowDark,
    required this.shadowLight,
  });

  /// Neumorphic shadow - Normal state
  /// 
  /// Dual shadow effect: dark shadow bottom-right, light highlight top-left
  List<BoxShadow> get neumorphic => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.4),
          offset: const Offset(6, 6),
          blurRadius: 12,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: shadowLight.withValues(alpha: 1.0),
          offset: const Offset(-6, -6),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  /// Neumorphic shadow - Pressed state
  /// 
  /// Inset effect: softer shadows closer to surface
  List<BoxShadow> get neumorphicPressed => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.3),
          offset: const Offset(3, 3),
          blurRadius: 6,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: shadowLight.withValues(alpha: 0.9),
          offset: const Offset(-3, -3),
          blurRadius: 6,
          spreadRadius: 0,
        ),
      ];

  /// Neumorphic inset shadow
  /// 
  /// For display areas and recessed surfaces
  List<BoxShadow> get neumorphicInset => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.5),
          offset: const Offset(3, 3),
          blurRadius: 8,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: shadowLight.withValues(alpha: 0.9),
          offset: const Offset(-3, -3),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// Elevated shadow - Light elevation
  List<BoxShadow> get elevated => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.2),
          offset: const Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
      ];

  /// Elevated shadow - Medium elevation
  List<BoxShadow> get elevatedMedium => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.3),
          offset: const Offset(0, 4),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// Elevated shadow - High elevation
  List<BoxShadow> get elevatedHigh => [
        BoxShadow(
          color: shadowDark.withValues(alpha: 0.4),
          offset: const Offset(0, 8),
          blurRadius: 16,
          spreadRadius: 0,
        ),
      ];
}
