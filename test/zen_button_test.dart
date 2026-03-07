import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenButton', () {
    testWidgets('renders with child widget', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              child: const Text('Test Button'),
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Test Button'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (WidgetTester tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              child: const Text('Test Button'),
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ZenButton));
      await tester.pumpAndSettle();

      expect(tapped, true);
    });

    testWidgets('does not call onTap when disabled', (
      WidgetTester tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              onTap: () => tapped = true,
              enabled: false,
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ZenButton));
      await tester.pumpAndSettle();

      expect(tapped, false);
    });

    testWidgets('applies custom colors', (WidgetTester tester) async {
      const customColor = Colors.red;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: customColor,
              shadowLight: Colors.white,
              shadowDark: Colors.red[700]!,
              onTap: () {},
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      final container = tester.widget<AnimatedContainer>(
        find.descendant(
          of: find.byType(ZenButton),
          matching: find.byType(AnimatedContainer),
        ),
      );

      expect((container.decoration as BoxDecoration).color, customColor);
    });

    testWidgets('renders with circular shape', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              shape: ZenButtonShape.circle,
              onTap: () {},
              child: const Icon(Icons.add),
            ),
          ),
        ),
      );

      final container = tester.widget<AnimatedContainer>(
        find.descendant(
          of: find.byType(ZenButton),
          matching: find.byType(AnimatedContainer),
        ),
      );

      expect((container.decoration as BoxDecoration).shape, BoxShape.circle);
    });

    testWidgets('renders with rectangular shape', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              shape: ZenButtonShape.rectangle,
              onTap: () {},
              child: const Text('Test'),
            ),
          ),
        ),
      );

      final container = tester.widget<AnimatedContainer>(
        find.descendant(
          of: find.byType(ZenButton),
          matching: find.byType(AnimatedContainer),
        ),
      );

      expect((container.decoration as BoxDecoration).shape, BoxShape.rectangle);
    });
  });
}
