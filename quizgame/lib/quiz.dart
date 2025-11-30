import 'package:flutter/material.dart';
import 'package:quizgame/data/questions.dart';
import 'package:quizgame/questionsScreen.dart';
import 'package:quizgame/result_screen.dart';
import 'package:quizgame/startingscreen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswer = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-Screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswer.add(answer);
    if (selectedAnswer.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswer = [];
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;

    if (activeScreen == 'start-screen') {
      screenWidget = Startingscreen(switchScreen);
    } else if (activeScreen == 'questions-Screen') {
      screenWidget = Questionsscreen(
        onSelectAnswer: chooseAnswer,
      );
    } else {
      screenWidget = ResultScreen(
        chosenAnswers: selectedAnswer, // ✅ only one parameter
        onRestart: restartQuiz, // ✅ restart button
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 78, 13, 151),
                Color.fromARGB(255, 107, 15, 168),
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
