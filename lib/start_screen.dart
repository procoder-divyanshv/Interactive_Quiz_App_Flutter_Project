import 'package:flutter/material.dart';
import 'package:quiz_app/custom_text.dart';


class StartScreen extends StatelessWidget{
 const StartScreen(this.startQuiz,{super.key});
  final void Function() startQuiz;  //ye function to hume quiz.dart mee rkhna pda taki start-screen me press krne ke baad
  //vo questions_screen pe ja ske.
  @override
  Widget build(context){
    return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/quiz-logo.png", width: 300
                ,color:const Color.fromARGB(100, 255, 255, 255), //this is the better way to add the tranparency to the image.
                ),
                const SizedBox(height: 80),
                const CustomText("Learn Flutter the fun way! "),
                const SizedBox(height: 60),
                OutlinedButton.icon(
                  onPressed: startQuiz,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    textStyle: TextStyle(fontSize: 20),
                  ),
                  icon: Icon(Icons.arrow_right_alt), //in this way i have added the icon with the text.
                  label: const Text("Start Quiz"), //for icon the child: is replaced with the icon: named argument.
                ),
              ],
            ),
          );
  }
}