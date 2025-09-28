import 'dart:math';
import 'package:flutter/material.dart';
final _random = Random();
Color _randomColor() {
  return Color.fromARGB(
    255,
    _random.nextInt(256),
    _random.nextInt(256),
    _random.nextInt(256),
  );
}
class GenrateRandomColorController {
  final ValueNotifier<(Color first, Color second)> colorsNotifier =
      ValueNotifier((_randomColor(), _randomColor()));
  void generateTwoDifferentColors() {
    Color first = _randomColor();
    Color second;
    do {
      second = _randomColor();
    } while (second.toARGB32() == first.toARGB32());
    colorsNotifier.value = (first, second);
  }
  void dispose() {
    colorsNotifier.dispose();
  }
}
