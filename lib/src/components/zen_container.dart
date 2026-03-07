import 'package:flutter/material.dart';
import '../theme/zen_shadows.dart';

/// A Neumorphic-style container with Zen-inspired design
/// 
/// Features:
/// - Multiple depth effects (flat, raised, inset)
/// - Multiple shapes (circle, rectangle, rounded rectangle)
/// - Adjustable shadow intensity
/// - Fully customizable
/// 
/// Example:
/// ```dart
/// ZenContainer(
///   depth: ZenDepth.raised,
///   backgroundColor: Colors.grey[300]!,
///   shadowLight: Colors.white,
///   shadowDark: Colors.grey[400]!,
///   child: Text('Content'),
/// )
/// ```
class ZenContainer extends StatelessWidget {
  /// The widget to display inside the container
  final Widget? child;
  
  /// Container width
  final double? width;
  
  /// Container height
  final double? height;
  
  /// Padding inside the container
  final EdgeInsetsGeometry? padding;
  
  /// Margin outside the container
  final EdgeInsetsGeometry? margin;
  
  /// Container shape
  final ZenContainerShape shape;
  
  /// Depth effect
  final ZenDepth depth;
  
  /// Border radius (for rectangle and rounded rectangle shapes)
  final double? borderRadius;
  
  /// Background color (required)
  final Color backgroundColor;
  
  /// Light shadow color for neumorphic effect (required for raised/inset depth)
  final Color? shadowLight;
  
  /// Dark shadow color for neumorphic effect (required for raised/inset depth)
  final Color? shadowDark;
  
  /// Shadow intensity (0.0 to 1.0)
  final double intensity;

  const ZenContainer({
    super.key,
    required this.backgroundColor,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.shape = ZenContainerShape.roundedRectangle,
    this.depth = ZenDepth.raised,
    this.borderRadius,
    this.shadowLight,
    this.shadowDark,
    this.intensity = 1.0,
  }) : assert(
          depth == ZenDepth.flat || (shadowLight != null && shadowDark != null),
          'shadowLight and shadowDark are required for raised/inset depth',
        );

  @override
  Widget build(BuildContext context) {
    // Determine shadows based on depth
    List<BoxShadow> shadows = [];
    if (depth != ZenDepth.flat && shadowLight != null && shadowDark != null) {
      final zenShadows = ZenShadows(
        shadowLight: shadowLight!,
        shadowDark: shadowDark!,
      );
      
      switch (depth) {
        case ZenDepth.raised:
          shadows = zenShadows.neumorphic;
          break;
        case ZenDepth.inset:
          shadows = zenShadows.neumorphicInset;
          break;
        case ZenDepth.flat:
          break;
      }
    }

    // Apply intensity
    if (intensity != 1.0 && shadows.isNotEmpty) {
      shadows = shadows.map((shadow) {
        return BoxShadow(
          color: shadow.color.withValues(alpha: shadow.color.a * intensity),
          offset: shadow.offset,
          blurRadius: shadow.blurRadius,
          spreadRadius: shadow.spreadRadius,
        );
      }).toList();
    }

    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: shape == ZenContainerShape.circle
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: shape != ZenContainerShape.circle
            ? BorderRadius.circular(
                borderRadius ??
                    (shape == ZenContainerShape.roundedRectangle ? 16 : 0),
              )
            : null,
        boxShadow: shadows,
      ),
      child: child,
    );
  }
}

/// Container shape options
enum ZenContainerShape {
  /// Circular container
  circle,
  
  /// Rectangle with sharp corners
  rectangle,
  
  /// Rectangle with rounded corners
  roundedRectangle,
}

/// Depth effect options
enum ZenDepth {
  /// No shadow (flat)
  flat,
  
  /// Raised with outer shadows
  raised,
  
  /// Recessed with inner shadows
  inset,
}
