import 'package:quiz_app/models/quiz_question.dart';

var questions = [
  QuizQuestion(
    'What are the main building blocks of flutter UI?',
    ['Widgets', 'Components', 'Blocks', 'Functions'],
  ),
  QuizQuestion(
    'Which of the following is a state management technique in Flutter?',
    ['Provider', 'Redux', 'Bloc', 'All of the above'],
  ),
  QuizQuestion(
    'What is the purpose of the pubspec.yaml file in a Flutter project?',
    [
      'To manage project dependencies and metadata',
      'To define the main entry point of the application',
      'To configure the build settings for different platforms',
      'To store application assets like images and fonts'
    ],
  ),
  QuizQuestion(
    'Which widget is used to create a scrollable list of items in Flutter?',
    ['ListView', 'GridView', 'Column', 'Row'],
  ),
  QuizQuestion(
    'What is the difference between StatelessWidget and StatefulWidget in Flutter?',
    [
      'StatelessWidget cannot change its state, while StatefulWidget can',
      'StatelessWidget is used for UI, while StatefulWidget is used for logic',
      'StatelessWidget is faster than StatefulWidget',
      'There is no difference'
    ],
  ),
];