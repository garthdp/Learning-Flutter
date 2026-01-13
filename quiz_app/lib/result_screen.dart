import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'questions_summary.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen(this.results, this.switchScreen, {super.key});

  final List<String> results;
  final void Function() switchScreen;
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < results.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].question,
        'correct_answer': questions[i].answers[0],
        'user_answer': results[i],
      });
    }
    return summary;
  }

  void restartQuiz() {
    results.clear();
    switchScreen();
  }

  @override
  Widget build(BuildContext context) {
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = getSummaryData()
        .where((data) => data['correct_answer'] == data['user_answer'])
        .length;
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'You did it! You have completed the quiz. You got $numCorrectQuestions out of $numTotalQuestions correct.',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            QuestionsSummary(getSummaryData()),
            OutlinedButton(onPressed: restartQuiz, child: Text("Restart")),
          ],
        ),
      ),
    );
  }
}
