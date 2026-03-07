import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenTheme', () {
    testWidgets('provides theme data to descendants', (
      WidgetTester tester,
    ) async {
      late ZenThemeData capturedTheme;

      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: Builder(
              builder: (context) {
                capturedTheme = ZenTheme.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(capturedTheme.brightness, Brightness.light);
      expect(capturedTheme.colors, isA<ZenColors>());
      expect(capturedTheme.typography, isA<ZenTypography>());
      expect(capturedTheme.shadows, isA<ZenShadows>());
    });

    testWidgets('light theme has correct brightness', (
      WidgetTester tester,
    ) async {
      late ZenThemeData capturedTheme;

      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: Builder(
              builder: (context) {
                capturedTheme = ZenTheme.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(capturedTheme.brightness, Brightness.light);
    });

    testWidgets('dark theme has correct brightness', (
      WidgetTester tester,
    ) async {
      late ZenThemeData capturedTheme;

      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.dark(),
            child: Builder(
              builder: (context) {
                capturedTheme = ZenTheme.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(capturedTheme.brightness, Brightness.dark);
    });

    testWidgets('theme updates trigger rebuild', (WidgetTester tester) async {
      ZenThemeData themeData = ZenThemeData.light();

      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              return ZenTheme(
                data: themeData,
                child: Builder(
                  builder: (context) {
                    final theme = ZenTheme.of(context);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          themeData = ZenThemeData.dark();
                        });
                      },
                      child: Text(
                        theme.brightness == Brightness.light ? 'Light' : 'Dark',
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Light'), findsOneWidget);

      await tester.tap(find.byType(GestureDetector));
      await tester.pumpAndSettle();

      expect(find.text('Dark'), findsOneWidget);
    });
  });

  group('ZenThemeData', () {
    test('light factory creates correct theme', () {
      final theme = ZenThemeData.light();

      expect(theme.brightness, Brightness.light);
      expect(theme.colors, isA<ZenColors>());
      expect(theme.typography, isA<ZenTypography>());
      expect(theme.shadows, isA<ZenShadows>());
    });

    test('dark factory creates correct theme', () {
      final theme = ZenThemeData.dark();

      expect(theme.brightness, Brightness.dark);
      expect(theme.colors, isA<ZenColors>());
      expect(theme.typography, isA<ZenTypography>());
      expect(theme.shadows, isA<ZenShadows>());
    });

    test('copyWith creates new instance with updated values', () {
      final original = ZenThemeData.light();
      final customColors = ZenColors.bambooForest();
      final copied = original.copyWith(colors: customColors);

      expect(copied.brightness, original.brightness);
      expect(copied.colors.primary, customColors.primary);
      expect(copied.typography, original.typography);
    });

    test('equality works correctly', () {
      final theme1 = ZenThemeData.light();
      final theme2 = ZenThemeData.light();
      final theme3 = ZenThemeData.dark();

      expect(theme1, theme2);
      expect(theme1, isNot(theme3));
    });
  });

  group('ZenColors', () {
    test('sandGarden factory creates correct colors', () {
      final colors = ZenColors.sandGarden();

      expect(colors.primary, isA<Color>());
      expect(colors.secondary, isA<Color>());
      expect(colors.accent, isA<Color>());
      expect(colors.background, isA<Color>());
      expect(colors.surface, isA<Color>());
      expect(colors.textPrimary, isA<Color>());
      expect(colors.textSecondary, isA<Color>());
      expect(colors.textDisabled, isA<Color>());
    });

    test('bambooForest factory creates correct colors', () {
      final colors = ZenColors.bambooForest();

      expect(colors.primary, isA<Color>());
      expect(colors.secondary, isA<Color>());
      expect(colors.accent, isA<Color>());
      expect(colors.background, isA<Color>());
      expect(colors.surface, isA<Color>());
      expect(colors.textPrimary, isA<Color>());
      expect(colors.textSecondary, isA<Color>());
      expect(colors.textDisabled, isA<Color>());
    });

    test('copyWith creates new instance with updated values', () {
      final original = ZenColors.sandGarden();
      final copied = original.copyWith(primary: Colors.red);

      expect(copied.primary, Colors.red);
      expect(copied.secondary, original.secondary);
      expect(copied.accent, original.accent);
    });

    test('equality works correctly', () {
      final colors1 = ZenColors.sandGarden();
      final colors2 = ZenColors.sandGarden();
      final colors3 = ZenColors.bambooForest();

      expect(colors1, colors2);
      expect(colors1, isNot(colors3));
    });
  });

  group('ZenTypography', () {
    test('standard factory creates correct typography', () {
      final typography = ZenTypography.standard(textColor: Colors.black);

      expect(typography.h1, isA<TextStyle>());
      expect(typography.h2, isA<TextStyle>());
      expect(typography.h3, isA<TextStyle>());
      expect(typography.body1, isA<TextStyle>());
      expect(typography.body2, isA<TextStyle>());
      expect(typography.caption, isA<TextStyle>());
      expect(typography.button, isA<TextStyle>());
    });

    test('copyWith creates new instance with updated values', () {
      final original = ZenTypography.standard(textColor: Colors.black);
      final customH1 = const TextStyle(fontSize: 48);
      final copied = original.copyWith(h1: customH1);

      expect(copied.h1, customH1);
      expect(copied.h2, original.h2);
      expect(copied.body1, original.body1);
    });

    test('equality works correctly', () {
      final typography1 = ZenTypography.standard(textColor: Colors.black);
      final typography2 = ZenTypography.standard(textColor: Colors.black);
      final typography3 = ZenTypography.standard(textColor: Colors.white);

      expect(typography1, typography2);
      expect(typography1, isNot(typography3));
    });
  });

  group('ZenShadows', () {
    test('creates correct shadow lists', () {
      final colors = ZenColors.sandGarden();
      final shadows = ZenShadows(colors: colors);

      expect(shadows.neumorphic, isA<List<BoxShadow>>());
      expect(shadows.neumorphicPressed, isA<List<BoxShadow>>());
      expect(shadows.neumorphicInset, isA<List<BoxShadow>>());
      expect(shadows.elevated, isA<List<BoxShadow>>());
      expect(shadows.elevatedMedium, isA<List<BoxShadow>>());
      expect(shadows.elevatedHigh, isA<List<BoxShadow>>());
    });

    test('neumorphic shadows have correct structure', () {
      final colors = ZenColors.sandGarden();
      final shadows = ZenShadows(colors: colors);

      expect(shadows.neumorphic.length, 2);
      expect(
        shadows.neumorphic[0].color.withValues(alpha: 1.0),
        colors.shadowDark.withValues(alpha: 1.0),
      );
      expect(
        shadows.neumorphic[1].color.withValues(alpha: 1.0),
        colors.shadowLight.withValues(alpha: 1.0),
      );
    });
  });

  group('ZenSpacing', () {
    test('has correct spacing values', () {
      expect(ZenSpacing.xs, 4.0);
      expect(ZenSpacing.sm, 8.0);
      expect(ZenSpacing.md, 16.0);
      expect(ZenSpacing.lg, 24.0);
      expect(ZenSpacing.xl, 32.0);
      expect(ZenSpacing.xxl, 48.0);
      expect(ZenSpacing.xxxl, 64.0);
    });

    test('follows 8dp grid system', () {
      expect(ZenSpacing.sm % 8, 0);
      expect(ZenSpacing.md % 8, 0);
      expect(ZenSpacing.lg % 8, 0);
      expect(ZenSpacing.xl % 8, 0);
      expect(ZenSpacing.xxl % 8, 0);
      expect(ZenSpacing.xxxl % 8, 0);
    });
  });
}
