import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenButton Benchmark', () {
    testWidgets('Button creation performance', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              onTap: () {},
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      stopwatch.stop();
      print('ZenButton creation time: ${stopwatch.elapsedMicroseconds}μs');
    });

    testWidgets('Multiple buttons rendering', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) => ZenButton(
                backgroundColor: Colors.grey[300]!,
                shadowLight: Colors.white,
                shadowDark: Colors.grey[400]!,
                onTap: () {},
                child: Text('Button $index'),
              ),
            ),
          ),
        ),
      );

      stopwatch.stop();
      print(
        '100 ZenButtons rendering time: ${stopwatch.elapsedMicroseconds}μs',
      );
    });

    testWidgets('Button press animation performance', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenButton(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              onTap: () {},
              child: const Text('Test Button'),
            ),
          ),
        ),
      );

      final stopwatch = Stopwatch()..start();

      await tester.tap(find.byType(ZenButton));
      await tester.pumpAndSettle();

      stopwatch.stop();
      print('Button press animation time: ${stopwatch.elapsedMicroseconds}μs');
    });
  });
}
