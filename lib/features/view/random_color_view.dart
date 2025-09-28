import 'package:flutter/material.dart';
import 'package:generate_random_color/features/manager/random_color_controller.dart';

class RandomColorView extends StatefulWidget {
  const RandomColorView({super.key});

  @override
  State<RandomColorView> createState() => _RandomColorViewState();
}

class _RandomColorViewState extends State<RandomColorView> {
  late final GenrateRandomColorController controller;

  @override
  void initState() {
    super.initState();
    controller = GenrateRandomColorController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<(Color, Color)>(
      valueListenable: controller.colorsNotifier,
      builder: (context, colors, _) {
        final (first, second) = colors;
        return GestureDetector(
          onTap: controller.generateTwoDifferentColors,
          child: Scaffold(
            backgroundColor: first,
            body: Center(
              child: Text(
                'Hello there',
                style: TextStyle(color: second, fontSize: 40),
              ),
            ),
          ),
        );
      },
    );
  }
}
