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
    return ZenTheme(
      data: _isDark ? ZenThemeData.dark() : ZenThemeData.light(),
      child: MaterialApp(
        title: 'ZenUIKit Example',
        debugShowCheckedModeBanner: false,
        home: ExampleHomePage(
          isDark: _isDark,
          onThemeToggle: () => setState(() => _isDark = !_isDark),
        ),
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

  @override
  Widget build(BuildContext context) {
    final theme = ZenTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.background,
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
                  Text('ZenUIKit', style: theme.typography.h1),
                  ZenButton(
                    shape: ZenButtonShape.circle,
                    width: 60,
                    height: 60,
                    onTap: onThemeToggle,
                    child: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                      color: theme.colors.textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ZenSpacing.sm),
              Text(
                'A beautiful Neumorphic UI component library',
                style: theme.typography.body2.copyWith(
                  color: theme.colors.textSecondary,
                ),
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
                          shape: ZenButtonShape.circle,
                          width: 80,
                          height: 80,
                          onTap: () =>
                              _showSnackBar(context, 'Circle button tapped!'),
                          child: Icon(
                            Icons.favorite,
                            size: 32,
                            color: theme.colors.textPrimary,
                          ),
                        ),
                        ZenButton(
                          shape: ZenButtonShape.rectangle,
                          width: 120,
                          height: 80,
                          onTap: () => _showSnackBar(
                            context,
                            'Rectangle button tapped!',
                          ),
                          child: Text(
                            'Click Me',
                            style: theme.typography.button,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ZenSpacing.md),
                    ZenButton(
                      shape: ZenButtonShape.rectangle,
                      style: ZenButtonStyle.accent,
                      width: double.infinity,
                      height: 60,
                      onTap: () =>
                          _showSnackBar(context, 'Accent button tapped!'),
                      child: Text(
                        'Accent Button',
                        style: theme.typography.button.copyWith(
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
                      width: 100,
                      height: 100,
                      depth: ZenDepth.flat,
                      child: Center(
                        child: Text('Flat', style: theme.typography.body2),
                      ),
                    ),
                    ZenContainer(
                      width: 100,
                      height: 100,
                      depth: ZenDepth.raised,
                      child: Center(
                        child: Text('Raised', style: theme.typography.body2),
                      ),
                    ),
                    ZenContainer(
                      width: 100,
                      height: 100,
                      depth: ZenDepth.inset,
                      child: Center(
                        child: Text('Inset', style: theme.typography.body2),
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
                      primaryText: '123.45',
                      secondaryText: '1 + 2 × 3 =',
                      width: double.infinity,
                      height: 120,
                    ),
                    SizedBox(height: ZenSpacing.md),
                    ZenDisplay(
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
                    Text('Heading 1', style: theme.typography.h1),
                    SizedBox(height: ZenSpacing.sm),
                    Text('Heading 2', style: theme.typography.h2),
                    SizedBox(height: ZenSpacing.sm),
                    Text('Heading 3', style: theme.typography.h3),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Body 1 - Primary body text',
                      style: theme.typography.body1,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Body 2 - Secondary body text',
                      style: theme.typography.body2,
                    ),
                    SizedBox(height: ZenSpacing.sm),
                    Text(
                      'Caption - Small text',
                      style: theme.typography.caption,
                    ),
                  ],
                ),
              ),

              SizedBox(height: ZenSpacing.xl),

              // Colors Section
              _buildSection(
                context,
                title: 'Colors',
                description: 'Zen-inspired color palette',
                child: Wrap(
                  spacing: ZenSpacing.sm,
                  runSpacing: ZenSpacing.sm,
                  children: [
                    _buildColorChip(context, 'Primary', theme.colors.primary),
                    _buildColorChip(
                      context,
                      'Secondary',
                      theme.colors.secondary,
                    ),
                    _buildColorChip(context, 'Accent', theme.colors.accent),
                    _buildColorChip(context, 'Success', theme.colors.success),
                    _buildColorChip(context, 'Warning', theme.colors.warning),
                    _buildColorChip(context, 'Error', theme.colors.error),
                    _buildColorChip(context, 'Info', theme.colors.info),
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
    final theme = ZenTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.typography.h2),
        SizedBox(height: ZenSpacing.xs),
        Text(
          description,
          style: theme.typography.body2.copyWith(
            color: theme.colors.textSecondary,
          ),
        ),
        SizedBox(height: ZenSpacing.md),
        child,
      ],
    );
  }

  Widget _buildColorChip(BuildContext context, String label, Color color) {
    final theme = ZenTheme.of(context);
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
        style: theme.typography.caption.copyWith(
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
