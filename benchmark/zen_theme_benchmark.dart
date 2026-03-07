import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ZenTheme Benchmark', () {
    testWidgets('Theme creation performance', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();
      
      final theme = ZenThemeData.light();
      
      stopwatch.stop();
      print('ZenThemeData.light() creation time: ${stopwatch.elapsedMicroseconds}μs');
      
      expect(theme, isNotNull);
    });

    testWidgets('Theme switching performance', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: const Scaffold(
              body: Text('Test'),
            ),
          ),
        ),
      );

      final stopwatch = Stopwatch()..start();
      
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.dark(),
            child: const Scaffold(
              body: Text('Test'),
            ),
          ),
        ),
      );
      
      await tester.pump();
      
      stopwatch.stop();
      print('Theme switching time: ${stopwatch.elapsedMicroseconds}μs');
    });

    testWidgets('Theme.of() lookup performance', (WidgetTester tester) async {
      late ZenThemeData theme;
      
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: Builder(
              builder: (context) {
                final stopwatch = Stopwatch()..start();
                
                for (int i = 0; i < 1000; i++) {
                  theme = ZenTheme.of(context);
                }
                
                stopwatch.stop();
                print('1000 ZenTheme.of() lookups: ${stopwatch.elapsedMicroseconds}μs');
                
                return const Text('Test');
              },
            ),
          ),
        ),
      );
      
      expect(theme, isNotNull);
    });

    testWidgets('Complex widget tree with theme', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();
      
      await tester.pumpWidget(
        MaterialApp(
          home: ZenTheme(
            data: ZenThemeData.light(),
            child: Scaffold(
              body: Column(
                children: List.generate(
                  20,
                  (index) => Row(
                    children: [
                      ZenButton(
                        onPressed: () {},
                        child: Text('Button $index'),
                      ),
                      ZenContainer(
                        child: Text('Container $index'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      
      stopwatch.stop();
      print('Complex widget tree rendering: ${stopwatch.elapsedMicroseconds}μs');
    });
  });
}
