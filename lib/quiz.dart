import 'package:flutter/material.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/result_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswer =
      []; //this is the list of the answers that we selected during the quiz
  //using Widget datatype the other screen can also be used here.
  // Widget? activeScreen; //can be null
  var activeScreen = 'start-screen';
  // @override
  // void initState(){
  //   activeScreen=StartScreen(switchScreen);
  //   super.initState();
  // }
  //there is an alternative way to switch the screen by using string.
  void switchScreen() {
    setState(() {
      selectedAnswer = [];
      activeScreen = 'question-screen';
    });
  }

  void restartSwitch() {
    setState(() {
      selectedAnswer = [];
      activeScreen = 'start-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswer.add(answer);
    if (selectedAnswer.length == question.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  @override
  Widget build(context) {
    final Widget screenWidget;

    if (activeScreen == 'start-screen') {
      screenWidget = StartScreen(switchScreen);
    } else if (activeScreen == 'question-screen') {
      screenWidget = QuestionsScreen(chooseAnswer);
    } else {
      screenWidget = ResultScreen(
        restartSwitch,
        selectedAnswer: selectedAnswer,
      );
    }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 17, 2, 154),
                const Color.fromARGB(255, 168, 11, 196),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child:
              screenWidget, //here i have used the ternary operator so that we can escape the initState()
          // to render the content conditionally.
        ),
      ),
    );
  }
}
