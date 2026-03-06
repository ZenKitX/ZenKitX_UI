# ZenUIKit Benchmarks

This directory contains performance benchmarks for ZenUIKit components.

## Running Benchmarks

To run all benchmarks:

```bash
flutter test benchmark/
```

To run a specific benchmark:

```bash
flutter test benchmark/zen_button_benchmark.dart
flutter test benchmark/zen_container_benchmark.dart
flutter test benchmark/zen_theme_benchmark.dart
```

## Benchmark Categories

### Component Benchmarks

- **zen_button_benchmark.dart**: Tests button creation, rendering, and animation performance
- **zen_container_benchmark.dart**: Tests container rendering with different depths and configurations
- **zen_theme_benchmark.dart**: Tests theme creation, switching, and lookup performance

## Interpreting Results

Benchmark results are printed in microseconds (μs). Lower values indicate better performance.

Key metrics to watch:
- Single widget creation: Should be < 10,000μs
- Multiple widget rendering: Should scale linearly
- Animation performance: Should be < 16,667μs (60 FPS)
- Theme lookups: Should be < 100μs per 1000 lookups

## Adding New Benchmarks

When adding new components, create corresponding benchmark files following this pattern:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_ui_kit/zen_ui_kit.dart';

void main() {
  group('ComponentName Benchmark', () {
    testWidgets('Test description', (WidgetTester tester) async {
      final stopwatch = Stopwatch()..start();
      
      // Your test code here
      
      stopwatch.stop();
      print('Operation time: \${stopwatch.elapsedMicroseconds}μs');
    });
  });
}
```
