import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenContainer Benchmark', () {
    testWidgets('Container creation performance', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();
      
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: ZenContainer(
                child: Text('Test Container'),
              ),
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
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: Scaffold(
              body: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemCount: 50,
                itemBuilder: (context, index) => ZenContainer(
                  child: Text('Container $index'),
                ),
              ),
            ),
          ),
        ),
      );
      
      stopwatch.stop();
      print('50 ZenContainers rendering time: ${stopwatch.elapsedMicroseconds}μs');
    });

    testWidgets('Container with different depths', (WidgetTester tester) async {
      final depths = [ZenDepth.flat, ZenDepth.raised, ZenDepth.sunken];
      
      for (final depth in depths) {
        final stopwatch = Stopwatch()..start();
        
        await tester.pumpWidget(
          MaterialApp(
            home: ZenTheme(
              data: ZenThemeData.light(),
              child: Scaffold(
                body: ZenContainer(
                  depth: depth,
                  child: const Text('Test'),
                ),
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
