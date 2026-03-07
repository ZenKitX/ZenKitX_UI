import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenUIKit Component Benchmark', () {
    testWidgets('Shadow system creation performance', (
      WidgetTester tester,
    ) async {
      final stopwatch = Stopwatch()..start();

      final shadows = ZenShadows(
        shadowLight: Colors.white,
        shadowDark: Colors.grey[400]!,
      );

      stopwatch.stop();
      print(
        'ZenShadows creation time: ${stopwatch.elapsedMicroseconds}μs',
      );

      expect(shadows, isNotNull);
    });

    testWidgets('Color parameter passing performance', (
      WidgetTester tester,
    ) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              child: const Text('Test'),
            ),
          ),
        ),
      );

      await tester.pump();

      stopwatch.stop();
      print('Direct color parameters time: ${stopwatch.elapsedMicroseconds}μs');
    });

    testWidgets('Multiple shadow calculations', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();

      for (int i = 0; i < 1000; i++) {
        ZenShadows(
          shadowLight: Colors.white,
          shadowDark: Colors.grey[400]!,
        );
      }

      stopwatch.stop();
      print(
        '1000 ZenShadows creations: ${stopwatch.elapsedMicroseconds}μs',
      );
    });

    testWidgets('Complex widget tree with components', (
      WidgetTester tester,
    ) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: List.generate(
                20,
                (index) => Row(
                  children: [
                    ZenButton(
                      backgroundColor: Colors.grey[300]!,
                      shadowLight: Colors.white,
                      shadowDark: Colors.grey[400]!,
                      onTap: () {},
                      child: Text('Button $index'),
                    ),
                    ZenContainer(
                      backgroundColor: Colors.grey[300]!,
                      shadowLight: Colors.white,
                      shadowDark: Colors.grey[400]!,
                      child: Text('Container $index'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      stopwatch.stop();
      print(
        'Complex widget tree rendering: ${stopwatch.elapsedMicroseconds}μs',
      );
    });
  });
}
