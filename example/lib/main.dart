import 'package:flutter/material.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  runApp(const ZenUIKitExampleApp());
}

class ZenUIKitExampleApp extends StatefulWidget {
  const ZenUIKitExampleApp({super.key});

  @override
  State<ZenUIKitExampleApp> createState() => _ZenUIKitExampleAppState();
}

class _ZenUIKitExampleAppState extends State<ZenUIKitExampleApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZenUIKit Example',
      debugShowCheckedModeBanner: false,
      home: ExampleHomePage(
        isDark: _isDark,
        onThemeToggle: () => setState(() => _isDark = !_isDark),
      ),
    );
  }
}

class ExampleHomePage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onThemeToggle;

  const ExampleHomePage({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
  });

  // Color scheme based on theme
  Color get backgroundColor => isDark ? Colors.grey[850]! : Colors.grey[300]!;
  Color get shadowLight => isDark ? Colors.grey[800]! : Colors.white;
  Color get shadowDark => isDark ? Colors.black : Colors.grey[400]!;
  Color get textPrimary => isDark ? Colors.white : Colors.black87;
  Color get textSecondary => isDark ? Colors.grey[400]! : Colors.grey[600]!;
  Color get accentColor => isDark ? Colors.blue[700]! : Colors.blue;
  
  // Typography instance
  ZenTypography get typography => ZenTypography.standard(textColor: textPrimary);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ZenSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ZenUIKit',
                    style: typography.h1,
                  ),
                  ZenButton(
                    backgroundColor: backgroundColor,
                    shadowLight: shadowLight,
                    shadowDark: shadowDark,
                    shape: ZenButtonShape.circle,
                    width: 60,
                    height: 60,
                    onTap: onThemeToggle,
                    child: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                      color: textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ZenSpacing.sm),
              Text(
                'A beautiful Neumorphic UI component library',
                style: typography.body2.copyWith(color: textSecondary),
              ),
              SizedBox(height: ZenSpacing.xl),

              // ZenButton Section
              _buildSection(
                context,
                title: 'ZenButton',
                description: 'Neumorphic buttons with smooth animations',
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ZenButton(
                          backgroundColor: backgroundColor,
                          shadowLight: shadowLight,
                          shadowDark: shadowDark,
                          shape: ZenButtonShape.circle,
                          width: 80,
                          height: 80,
                          onTap: () =>
                              _showSnackBar(context, 'Circle button tapped!'),
                          child: Icon(
                            Icons.favorite,
                            size: 32,
                            color: textPrimary,
                          ),
                        ),
                        ZenButton(
                          backgroundColor: backgroundColor,
                          shadowLight: shadowLight,
                          shadowDark: shadowDark,
                          shape: ZenButtonShape.rectangle,
                          width: 120,
                          height: 80,
                          onTap: () => _showSnackBar(
                            context,
                            'Rectangle button tapped!',
                          ),
                          child: Text(
                            'Click Me',
                            style: typography.button,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ZenSpacing.md),
                    ZenButton(
                      backgroundColor: accentColor,
                      shape: ZenButtonShape.rectangle,
                      style: ZenButtonStyle.accent,
                      width: double.infinity,
                      height: 60,
                      onTap: () =>
                          _showSnackBar(context, 'Accent button tapped!'),
                      child: Text(
                        'Accent Button',
                        style: typography.button.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xl),

              // ZenContainer Section
              _buildSection(
                context,
                title: 'ZenContainer',
                description: 'Containers with depth effects',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ZenContainer(
                      backgroundColor: backgroundColor,
                      width: 100,
                      height: 100,
                      depth: ZenDepth.flat,
                      child: Center(
                        child: Text(
                          'Flat',
                          style: typography.body2,
                        ),
                      ),
                    ),
                    ZenContainer(
                      backgroundColor: backgroundColor,
                      shadowLight: shadowLight,
                      shadowDark: shadowDark,
                      width: 100,
                      height: 100,
                      depth: ZenDepth.raised,
                      child: Center(
                        child: Text(
                          'Raised',
                          style: typography.body2,
                        ),
                      ),
                    ),
                    ZenContainer(
                      backgroundColor: backgroundColor,
                      shadowLight: shadowLight,
                      shadowDark: shadowDark,
                      width: 100,
                      height: 100,
                      depth: ZenDepth.inset,
                      child: Center(
                        child: Text(
                          'Inset',
                          style: typography.body2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xl),

              // ZenDisplay Section
              _buildSection(
                context,
                title: 'ZenDisplay',
                description: 'Display widget for text and numbers',
                child: Column(
                  children: [
                    ZenDisplay(
                      backgroundColor: backgroundColor,
                      shadowLight: shadowLight,
                      shadowDark: shadowDark,
                      primaryText: '123.45',
                      secondaryText: '1 + 2 × 3 =',
                      width: double.infinity,
                      height: 120,
                    ),
                    SizedBox(height: ZenSpacing.md),
                    ZenDisplay(
                      backgroundColor: backgroundColor,
                      shadowLight: shadowLight,
                      shadowDark: shadowDark,
                      primaryText: 'Hello World',
                      width: double.infinity,
                      height: 80,
                      showCursor: true,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xl),

              // Typography Section
              _buildSection(
                context,
                title: 'Typography',
                description: 'Zen-inspired text styles',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Heading 1',
                      style: typography.h1,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Heading 2',
                      style: typography.h2,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Heading 3',
                      style: typography.h3,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Body 1 - Primary body text',
                      style: typography.body1,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Body 2 - Secondary body text',
                      style: typography.body2.copyWith(color: textSecondary),
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Caption - Small text',
                      style: typography.caption.copyWith(
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xl),

              // Colors Section
              _buildSection(
                context,
                title: 'Colors',
                description: 'Example color palette',
                child: Wrap(
                  spacing: ZenSpacing.sm,
                  runSpacing: ZenSpacing.sm,
                  children: [
                    _buildColorChip('Blue', Colors.blue),
                    _buildColorChip('Green', Colors.green),
                    _buildColorChip('Orange', Colors.orange),
                    _buildColorChip('Red', Colors.red),
                    _buildColorChip('Purple', Colors.purple),
                    _buildColorChip('Teal', Colors.teal),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required String description,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: typography.h2,
        ),
        SizedBox(height: ZenSpacing.xs),
        Text(
          description,
          style: typography.body2.copyWith(color: textSecondary),
        ),
        SizedBox(height: ZenSpacing.md),
        child,
      ],
    );
  }

  Widget _buildColorChip(String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ZenSpacing.md,
        vertical: ZenSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: typography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }
}
