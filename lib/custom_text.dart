import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  const CustomText(this.output, {super.key});
  final String output;

  @override
  Widget build(context) {
    return Text(
      output,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(color: const Color.fromARGB(255, 243, 162, 233), fontSize: 30, fontWeight: FontWeight.normal),
      ),
      textAlign: TextAlign.center,
    );
  }
}
