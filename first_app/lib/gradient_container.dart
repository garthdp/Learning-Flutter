import 'package:flutter/material.dart';
import 'package:first_app/styled_text.dart';
import 'package:first_app/dice_roller.dart';

class GradientContainer extends StatelessWidget {
  GradientContainer(this.colorOne, this.colorTwo, this.colors, {super.key});

  var activeDiceImage = 6;

  void rollDice() {
    activeDiceImage = 1;
    print(" Dice Rolled! ");
  }

  final Color colorOne;
  final Color colorTwo;
  final List<Color> colors;

  @override
  Widget build(context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.isNotEmpty ? colors[0] : colorOne,
            colors.length > 1 ? colors[1] : colorTwo,
          ],
        ),
      ),
      child: Center(
        child: DiceRoller(),
      ),
    );
  }
}
