import 'package:flutter/material.dart';
import '../theme/zen_theme.dart';

/// A beautiful Neumorphic-style button with Zen-inspired design
/// 
/// Features:
/// - Smooth press animation
/// - Neumorphic shadow effects
/// - Customizable colors and sizes
/// - Support for circular and rectangular shapes
/// - Optional accent/highlight style
/// 
/// Example:
/// ```dart
/// ZenButton(
///   child: Text('Click Me'),
///   onTap: () => print('Tapped!'),
/// )
/// ```
class ZenButton extends StatefulWidget {
  /// The widget to display inside the button
  final Widget child;
  
  /// Callback when button is tapped
  final VoidCallback? onTap;
  
  /// Button width (null for auto-sizing)
  final double? width;
  
  /// Button height (null for auto-sizing)
  final double? height;
  
  /// Button shape
  final ZenButtonShape shape;
  
  /// Button style variant
  final ZenButtonStyle style;
  
  /// Custom background color (overrides theme)
  final Color? backgroundColor;
  
  /// Custom text color (overrides theme)
  final Color? textColor;
  
  /// Padding inside the button
  final EdgeInsetsGeometry? padding;
  
  /// Border radius (only for rectangular shape)
  final double? borderRadius;
  
  /// Whether the button is enabled
  final bool enabled;
  
  /// Animation duration for press effect
  final Duration animationDuration;
  
  /// Scale factor when pressed (0.0 to 1.0)
  final double pressedScale;

  const ZenButton({
    super.key,
    required this.child,
    this.onTap,
    this.width,
    this.height,
    this.shape = ZenButtonShape.circle,
    this.style = ZenButtonStyle.normal,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.borderRadius,
    this.enabled = true,
    this.animationDuration = const Duration(milliseconds: 150),
    this.pressedScale = 0.95,
  });

  @override
  State<ZenButton> createState() => _ZenButtonState();
}

class _ZenButtonState extends State<ZenButton> with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pressedScale,
    ).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (!widget.enabled || widget.onTap == null) return;
    setState(() => _isPressed = true);
    _scaleController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    if (!widget.enabled || widget.onTap == null) return;
    setState(() => _isPressed = false);
    _scaleController.reverse();
    widget.onTap?.call();
  }

  void _handleTapCancel() {
    if (!widget.enabled || widget.onTap == null) return;
    setState(() => _isPressed = false);
    _scaleController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ZenTheme.of(context);
    final isAccent = widget.style == ZenButtonStyle.accent;
    
    // Determine colors based on theme and style
    final backgroundColor = widget.backgroundColor ??
        (isAccent ? theme.colors.accent : theme.colors.surface);
    
    final textColor = widget.textColor ??
        (isAccent ? Colors.white : theme.colors.textPrimary);

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOutCubic,
          width: widget.width,
          height: widget.height,
          padding: widget.padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: widget.shape == ZenButtonShape.circle
                ? BoxShape.circle
                : BoxShape.rectangle,
            borderRadius: widget.shape == ZenButtonShape.rectangle
                ? BorderRadius.circular(widget.borderRadius ?? 16)
                : null,
            boxShadow: isAccent
                ? [] // Accent buttons don't have shadows
                : (_isPressed
                    ? theme.shadows.neumorphicPressed
                    : theme.shadows.neumorphic),
          ),
          child: DefaultTextStyle(
            style: TextStyle(color: textColor),
            child: IconTheme(
              data: IconThemeData(color: textColor),
              child: Center(child: widget.child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Button shape options
enum ZenButtonShape {
  /// Circular button
  circle,
  
  /// Rectangular button with rounded corners
  rectangle,
}

/// Button style variants
enum ZenButtonStyle {
  /// Normal neumorphic style with shadows
  normal,
  
  /// Accent/highlight style without shadows
  accent,
}
