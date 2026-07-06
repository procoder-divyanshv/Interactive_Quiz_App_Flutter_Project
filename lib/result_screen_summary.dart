import 'package:flutter/material.dart';

class ResultScreenSummary extends StatelessWidget {
  const ResultScreenSummary(this.data, {super.key});
  final List<Map<String, Object>> data;
  @override
  Widget build(context) {
    final color1=Colors.green;
    final color2= Colors.red;
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        //this is the new widget that is used to enable the scroll of the screen.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            ...data.map((item) {
              final isCorrect = item['correct_ans']==item['selected_ans'];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isCorrect?color1:color2,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      ((item['q_index'] as int) + 1)
                          .toString(), //this is called the type_casting in Dart.
                      style: TextStyle(color: Colors.black, fontSize:20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['q'].toString(),
                          style: TextStyle(color: Colors.white, fontSize:25),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item['selected_ans'].toString(),
                          style: TextStyle(color: const Color.fromARGB(255, 225, 57, 255), fontSize:22),
                        ),
                        Text(
                          item['correct_ans'].toString(),
                          style: TextStyle(color: Colors.lightBlueAccent, fontSize:22),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
