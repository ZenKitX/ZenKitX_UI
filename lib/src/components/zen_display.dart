import 'package:flutter/material.dart';
import '../theme/zen_shadows.dart';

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
///   backgroundColor: Colors.grey[300]!,
///   shadowLight: Colors.white,
///   shadowDark: Colors.grey[400]!,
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
  
  /// Background color (defaults to Colors.grey[300])
  final Color? backgroundColor;
  
  /// Light shadow color for neumorphic effect
  final Color? shadowLight;
  
  /// Dark shadow color for neumorphic effect
  final Color? shadowDark;
  
  /// Whether to show blinking cursor
  final bool showCursor;
  
  /// Cursor color (defaults to black87)
  final Color? cursorColor;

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
    this.shadowLight,
    this.shadowDark,
    this.showCursor = false,
    this.cursorColor,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? Colors.grey[300]!;
    
    // Generate inset shadows if colors provided
    List<BoxShadow> shadows = [];
    if (shadowLight != null && shadowDark != null) {
      final zenShadows = ZenShadows(
        shadowLight: shadowLight!,
        shadowDark: shadowDark!,
      );
      shadows = zenShadows.neumorphicInset;
    }

    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding ?? const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: shadows,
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
                  const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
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
                      const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        color: Colors.black87,
                      ),
                  textAlign: textAlign,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (showCursor)
                _BlinkingCursor(
                  color: cursorColor ?? Colors.black87,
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
