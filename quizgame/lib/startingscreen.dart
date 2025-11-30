import 'package:flutter/material.dart';

class Startingscreen extends StatelessWidget {
  const Startingscreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //SizedBox(height: 100),
          Image.asset('assets/images/quiz-logo.png'),
          SizedBox(
            height: MediaQuery.of(context).size.height * (80 / 800),
          ),
          Text("Learn Flutter in Fun Way",
              style: TextStyle(color: Colors.white, fontSize: 30)),

          OutlinedButton.icon(
            onPressed: () {
              startQuiz();
            },
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
            icon: Icon(
              Icons.arrow_forward,
              size: 30,
              color: Colors.white,
            ),
            label: Text(
              "Start Quiz",
              style: TextStyle(color: Colors.white, fontSize: 25),
            ),
          ),
        ],
      ),
    );
  }
}
