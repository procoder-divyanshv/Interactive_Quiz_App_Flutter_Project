import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.text, this.checkAnswer, {super.key});
  final String text;
  final void Function() checkAnswer;
  @override
  Widget build(context) {
    return Container(
      margin: const EdgeInsets.only(bottom:20),
      child: ElevatedButton(
        onPressed: checkAnswer,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical : 10),
          backgroundColor: const Color.fromARGB(255, 4, 15, 72),
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontSize: 20),
          shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(text,textAlign: TextAlign.center,
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold,),
        ),
        ),
        
    );
  }
}

