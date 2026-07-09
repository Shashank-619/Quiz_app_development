import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  //by including answerText and onTap inside the bracket, they become named arguments
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });
  final String answerText;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:onTap,

      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(
          255,
          33,
          1,
          95,
        ), //changes the color of the button
        foregroundColor:
            Colors.white, //changes the color of the text inside the button
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 40),
      ),
      child: Text(answerText, textAlign: TextAlign.center),
    );
  }
}
