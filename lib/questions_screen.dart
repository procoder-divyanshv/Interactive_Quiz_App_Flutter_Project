import 'package:flutter/material.dart';
import 'package:quiz_app/custom_text.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen(this.onSelectAnswer, {super.key});
  final void Function(String ans) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsState();
  }
}

class _QuestionsState extends State<QuestionsScreen> {
  var questionIndex = 0;
  void whenQuestionAnswered(String item) {
    widget.onSelectAnswer(item); //this is the feature of the flutter.
    if (questionIndex < question.length-1) {
      setState(() {
        // if(questionIndex == question.length){
        //   ResultScreen();
        // }

        questionIndex++;
        //increasing the question index.
      }); //setState() is used to re-render the updated content.
    }
  }

  void onPressed() {}
  @override
  Widget build(context) {
    final currentQuestions = question[questionIndex];
    return Center(
      child: Container(
        margin: const EdgeInsets.all(50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomText(currentQuestions.text),
            const SizedBox(height: 50),
            ...currentQuestions.getShuffledList().map((item) {
              return AnswerButton(item, () {
                whenQuestionAnswered(item);
              });
            }),

            //this is basically called the spreading.
          ],
        ),
      ),
    );
  }
}



//map() does not change the original list item order
//but the shuffle() method will change it.