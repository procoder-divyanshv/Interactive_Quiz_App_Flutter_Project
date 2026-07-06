import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/custom_text.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
// import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/result_screen_summary.dart';
class ResultScreen extends StatelessWidget{
  const ResultScreen(this.restart,{super.key, required this.selectedAnswer});
  final void Function() restart;
  final List<String> selectedAnswer;

  List<Map<String,Object>> getSummary(){
    final List<Map<String,Object>> summary= [];
    for(var i=0; i<selectedAnswer.length && i<question.length;i++){
        summary.add({
          'q_index': i,
          'q': question[i].text,
          'correct_ans': question[i].ans[0], 
          'selected_ans': selectedAnswer[i],
        });
    }
    return summary;

  }
  
  @override
  Widget build(context){
    final data = getSummary();
    final totalQuestions = question.length;
    final answeredQuestions = data.where((item){
      return (item['correct_ans'] == item['selected_ans']);
    }).length ;
    return Container(
      margin: EdgeInsets.all(40), 
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomText('You answered $answeredQuestions out of $totalQuestions correclty.'),
          SizedBox(height: 30),
          ResultScreenSummary(data),
          SizedBox(height: 30 ),

          OutlinedButton.icon(
            onPressed: restart,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            icon: Icon(Icons.replay),
            label: Text('Restart Quiz',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
            ),
            ),),

        ],
      ),
    );
  }

}