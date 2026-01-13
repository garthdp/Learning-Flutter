import 'package:flutter/material.dart';
import 'package:quiz_app/questions_screen.dart';
import 'start_screen.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  _QuizState createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  // late Widget activeScreen;
  var swtichScreen = 'start-screen';
  final List<String> selectedAnswers = [];

  // @override
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();
  // }

  void switchScreen() {
    setState(() {
      swtichScreen = 'question-screen';
      // activeScreen = QuestionScreen();
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      //go to result screen
      setState(() {
        swtichScreen = 'result-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen);
    switch (swtichScreen) {
      case 'result-screen':
        screenWidget = ResultScreen(
          selectedAnswers,
          switchScreen,
        );
        break;
      case 'question-screen':
        screenWidget = QuestionScreen(onSelectAnswer: chooseAnswer);
        break;
      case 'start-screen':
        screenWidget = StartScreen(switchScreen);
        break;
      default:
        screenWidget = StartScreen(switchScreen);
    }
    return MaterialApp(
      title: 'Quiz App',
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 69, 7, 94),
                Color.fromARGB(255, 88, 18, 146),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
