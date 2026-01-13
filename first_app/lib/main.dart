import 'package:flutter/material.dart';
import 'package:first_app/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradientContainer(
          Color.fromARGB(255, 216, 255, 252),
          Color.fromARGB(255, 129, 250, 234),
          [Colors.purple, Colors.orange],
        ),
      ),
    ),
  );
}
