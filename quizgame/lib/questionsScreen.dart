import 'package:flutter/material.dart';
import 'package:quizgame/answer_button.dart';
import 'package:quizgame/data/questions.dart';

class Questionsscreen extends StatefulWidget {
  const Questionsscreen({super.key, required this.onSelectAnswer});

  final void Function(String abswer) onSelectAnswer;

  @override
  State<Questionsscreen> createState() => _QuestionsscreenState();
}

class _QuestionsscreenState extends State<Questionsscreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 30,
            ),
            ...currentQuestion.getShuffledAnswers().map((answer) {
              return AnswerButton(
                  answerText: answer,
                  onTap: () {
                    answerQuestion(answer);
                  });
            }),
          ],
        ),
      ),
    );
  }
}
