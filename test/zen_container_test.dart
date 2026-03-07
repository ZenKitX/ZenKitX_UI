import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenContainer', () {
    testWidgets('renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              width: 100,
              height: 100,
              child: const Text('Test'),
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
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              width: 100,
              height: 100,
              depth: ZenDepth.flat,
              child: const Text('Flat'),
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
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              width: 100,
              height: 100,
              depth: ZenDepth.raised,
              child: const Text('Raised'),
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
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              width: 100,
              height: 100,
              depth: ZenDepth.inset,
              child: const Text('Inset'),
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
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.blue,
              shadowLight: Colors.white,
              shadowDark: Colors.blue[700]!,
              width: 100,
              height: 100,
              child: const Text('Custom'),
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
          home: Scaffold(
            body: Column(
              children: [
                ZenContainer(
                  backgroundColor: Colors.grey[300]!,
                  shadowLight: Colors.white,
                  shadowDark: Colors.grey[400]!,
                  width: 100,
                  height: 100,
                  shape: ZenContainerShape.circle,
                  child: const Text('Circle'),
                ),
                ZenContainer(
                  backgroundColor: Colors.grey[300]!,
                  shadowLight: Colors.white,
                  shadowDark: Colors.grey[400]!,
                  width: 100,
                  height: 100,
                  shape: ZenContainerShape.rectangle,
                  child: const Text('Rectangle'),
                ),
                ZenContainer(
                  backgroundColor: Colors.grey[300]!,
                  shadowLight: Colors.white,
                  shadowDark: Colors.grey[400]!,
                  width: 100,
                  height: 100,
                  shape: ZenContainerShape.roundedRectangle,
                  child: const Text('Rounded'),
                ),
              ],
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
