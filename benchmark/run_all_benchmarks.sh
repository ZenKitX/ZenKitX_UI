#!/bin/bash

# Run all ZenUIKit benchmarks

echo "Running ZenUIKit Benchmarks..."
echo "=============================="
echo ""

echo "Running ZenButton Benchmark..."
flutter test benchmark/zen_button_benchmark.dart
echo ""

echo "Running ZenContainer Benchmark..."
flutter test benchmark/zen_container_benchmark.dart
echo ""

echo "Running ZenTheme Benchmark..."
flutter test benchmark/zen_theme_benchmark.dart
echo ""

echo "=============================="
echo "All benchmarks completed!"
