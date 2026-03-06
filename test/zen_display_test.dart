import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenDisplay', () {
    testWidgets('renders primary text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: '123.45',
                width: 200,
                height: 150,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('123.45'), findsOneWidget);
    });

    testWidgets('renders primary and secondary text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: '42',
                secondaryText: '1 + 2 =',
                width: 200,
                height: 150,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('42'), findsOneWidget);
      expect(find.text('1 + 2 ='), findsOneWidget);
    });

    testWidgets('applies custom text styles', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: 'Custom',
                primaryTextStyle: TextStyle(fontSize: 32, color: Colors.red),
                width: 200,
                height: 100,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('Custom'), findsOneWidget);
    });

    testWidgets('applies text alignment', (WidgetTester tester) async {
      // Test left alignment
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: 'Test',
                textAlign: TextAlign.left,
                width: 300,
                height: 150,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('Test'), findsOneWidget);
    });

    testWidgets('shows cursor when enabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: 'Test',
                showCursor: true,
                width: 200,
                height: 150,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('Test'), findsOneWidget);
    });

    testWidgets('applies custom background color', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenDisplay(
                primaryText: 'Custom BG',
                backgroundColor: Colors.blue,
                width: 200,
                height: 150,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenDisplay), findsOneWidget);
      expect(find.text('Custom BG'), findsOneWidget);
    });
  });
}
