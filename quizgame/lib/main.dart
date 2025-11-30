import 'package:flutter/material.dart';
import 'package:quizgame/quiz.dart';

void main() {
  runApp(const QuizGame());
}

class QuizGame extends StatelessWidget {
  const QuizGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Quiz();
  }
}
