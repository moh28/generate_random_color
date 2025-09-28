import 'package:flutter_test/flutter_test.dart';
import 'package:generate_random_color/features/manager/random_color_controller.dart';

void main() {
  group('GenrateRandomColorController', () {
    late GenrateRandomColorController controller;

    setUp(() {
      controller = GenrateRandomColorController();
    });

    tearDown(() {
      controller.dispose();
    });

    test('initial colors are not the same', () {
      final (first, second) = controller.colorsNotifier.value;
      expect(first, isNot(equals(second)));
    });

    test('generateTwoDifferentColors produces different colors', () {
      controller.generateTwoDifferentColors();
      final (first, second) = controller.colorsNotifier.value;
      expect(first, isNot(equals(second)));
    });

    test('notifyListeners is called when colors change', () {
      var notified = false;
      controller.colorsNotifier.addListener(() {
        notified = true;
      });

      controller.generateTwoDifferentColors();

      expect(notified, isTrue);
    });

    test('multiple calls produce new colors', () {
      final initialColors = controller.colorsNotifier.value;
      controller.generateTwoDifferentColors();
      final newColors = controller.colorsNotifier.value;

      expect(newColors, isNot(equals(initialColors)));
    });
  });
}
