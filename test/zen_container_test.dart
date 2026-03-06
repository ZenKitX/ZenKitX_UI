import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenContainer', () {
    testWidgets('renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                width: 100,
                height: 100,
                child: Text('Test'),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsOneWidget);
      expect(find.text('Test'), findsOneWidget);
    });

    testWidgets('applies flat depth correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                width: 100,
                height: 100,
                depth: ZenDepth.flat,
                child: Text('Flat'),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsOneWidget);
      expect(find.text('Flat'), findsOneWidget);
    });

    testWidgets('applies raised depth correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                width: 100,
                height: 100,
                depth: ZenDepth.raised,
                child: Text('Raised'),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsOneWidget);
      expect(find.text('Raised'), findsOneWidget);
    });

    testWidgets('applies inset depth correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                width: 100,
                height: 100,
                depth: ZenDepth.inset,
                child: Text('Inset'),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsOneWidget);
      expect(find.text('Inset'), findsOneWidget);
    });

    testWidgets('applies custom background color', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                width: 100,
                height: 100,
                backgroundColor: Colors.blue,
                child: Text('Custom'),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsOneWidget);
      expect(find.text('Custom'), findsOneWidget);
    });

    testWidgets('applies different shapes', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: Column(
                children: [
                  ZenContainer(
                    width: 100,
                    height: 100,
                    shape: ZenContainerShape.circle,
                    child: Text('Circle'),
                  ),
                  ZenContainer(
                    width: 100,
                    height: 100,
                    shape: ZenContainerShape.rectangle,
                    child: Text('Rectangle'),
                  ),
                  ZenContainer(
                    width: 100,
                    height: 100,
                    shape: ZenContainerShape.roundedRectangle,
                    child: Text('Rounded'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ZenContainer), findsNWidgets(3));
      expect(find.text('Circle'), findsOneWidget);
      expect(find.text('Rectangle'), findsOneWidget);
      expect(find.text('Rounded'), findsOneWidget);
    });
  });
}
