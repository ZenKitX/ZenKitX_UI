import 'package:flutter/material.dart';
import '../theme/zen_theme.dart';

/// A Neumorphic-style display widget for showing text or numbers
/// 
/// Features:
/// - Inset neumorphic effect
/// - Blinking cursor animation
/// - Primary and secondary text support
/// - Customizable text alignment
/// 
/// Example:
/// ```dart
/// ZenDisplay(
///   primaryText: '123.45',
///   secondaryText: '1 + 2 =',
/// )
/// ```
class ZenDisplay extends StatelessWidget {
  /// Primary text to display (required)
  final String primaryText;
  
  /// Secondary text to display (optional)
  final String? secondaryText;
  
  /// Display width
  final double? width;
  
  /// Display height
  final double? height;
  
  /// Padding inside the display
  final EdgeInsetsGeometry? padding;
  
  /// Margin outside the display
  final EdgeInsetsGeometry? margin;
  
  /// Border radius
  final double borderRadius;
  
  /// Custom primary text style
  final TextStyle? primaryTextStyle;
  
  /// Custom secondary text style
  final TextStyle? secondaryTextStyle;
  
  /// Text alignment
  final TextAlign textAlign;
  
  /// Custom background color (overrides theme)
  final Color? backgroundColor;
  
  /// Whether to show blinking cursor
  final bool showCursor;

  const ZenDisplay({
    super.key,
    required this.primaryText,
    this.secondaryText,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius = 16,
    this.primaryTextStyle,
    this.secondaryTextStyle,
    this.textAlign = TextAlign.right,
    this.backgroundColor,
    this.showCursor = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ZenTheme.of(context);
    final bgColor = backgroundColor ?? theme.colors.surface;

    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding ?? const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: theme.shadows.neumorphicInset,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: textAlign == TextAlign.right
            ? CrossAxisAlignment.end
            : (textAlign == TextAlign.left
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center),
        children: [
          if (secondaryText != null)
            Text(
              secondaryText!,
              style: secondaryTextStyle ??
                  theme.typography.body2.copyWith(
                    color: theme.colors.textSecondary,
                  ),
              textAlign: textAlign,
            ),
          if (secondaryText != null) const SizedBox(height: 8),
          Row(
            mainAxisAlignment: textAlign == TextAlign.right
                ? MainAxisAlignment.end
                : (textAlign == TextAlign.left
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center),
            children: [
              Flexible(
                child: Text(
                  primaryText,
                  style: primaryTextStyle ??
                      theme.typography.h1.copyWith(
                        color: theme.colors.textPrimary,
                      ),
                  textAlign: textAlign,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (showCursor)
                _BlinkingCursor(
                  color: theme.colors.textPrimary,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Blinking cursor widget
class _BlinkingCursor extends StatefulWidget {
  final Color color;

  const _BlinkingCursor({required this.color});

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: 2,
        height: 40,
        margin: const EdgeInsets.only(left: 4),
        color: widget.color,
      ),
    );
  }
}
