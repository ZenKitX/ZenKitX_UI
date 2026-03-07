import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenContainer Benchmark', () {
    testWidgets('Container creation performance', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenContainer(
              backgroundColor: Colors.grey[300]!,
              shadowLight: Colors.white,
              shadowDark: Colors.grey[400]!,
              child: const Text('Test Container'),
            ),
          ),
        ),
      );

      stopwatch.stop();
      print('ZenContainer creation time: ${stopwatch.elapsedMicroseconds}μs');
    });

    testWidgets('Multiple containers rendering', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemCount: 50,
              itemBuilder: (context, index) => ZenContainer(
                backgroundColor: Colors.grey[300]!,
                shadowLight: Colors.white,
                shadowDark: Colors.grey[400]!,
                child: Text('Container $index'),
              ),
            ),
          ),
        ),
      );

      stopwatch.stop();
      print(
        '50 ZenContainers rendering time: ${stopwatch.elapsedMicroseconds}μs',
      );
    });

    testWidgets('Container with different depths', (WidgetTester tester) async {
      final depths = [ZenDepth.flat, ZenDepth.raised, ZenDepth.inset];

      for (final depth in depths) {
        final stopwatch = Stopwatch()..start();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ZenContainer(
                backgroundColor: Colors.grey[300]!,
                shadowLight: depth != ZenDepth.flat ? Colors.white : null,
                shadowDark: depth != ZenDepth.flat ? Colors.grey[400]! : null,
                depth: depth,
                child: const Text('Test'),
              ),
            ),
          ),
        );

        stopwatch.stop();
        print('ZenContainer with $depth: ${stopwatch.elapsedMicroseconds}μs');
      }
    });
  });
}
