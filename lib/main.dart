import 'package:flutter/material.dart';
import 'package:generate_random_color/features/view/random_color_view.dart';

void main() {
  runApp(const GenerateRandomColor());
}

class GenerateRandomColor extends StatelessWidget {
  const GenerateRandomColor({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Random Color Generator',
      home: const RandomColorView(),
    );
  }
}
