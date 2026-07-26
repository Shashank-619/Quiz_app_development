import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});
  final void Function() startQuiz;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz-logo.png',
            width: 100,
            color: const Color.fromARGB(
              150,
              255,
              255,
              255,
            ) /*This is a way to add opacity by simply choosing a color and adjusting the opacity of it while keeping rgb a constant value*/,
          ),
          SizedBox(
            height: 80,
          ), // it takes that amount of space that i tell it to take
          Text(
            'Learn Flutter the fun way',
            style: GoogleFonts.lato(color: Colors.white, fontSize: 24),
          ),
          SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: startQuiz,//since at the top we have assigned startQuiz to be a function(void) onPressed{now an argument which takes a function} can directly take startQuiz [pointer to a function]
            //To style the button
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30)
              )
            ), //foreground color changes the color of the button
            label: Text('Start Quiz'), //{For OutlinedButton.icon}
            icon: Icon(Icons.arrow_right_alt),

            //child: Text('Start Quiz'),{This can be used with button but cannot be used for OutlinedButton.icon(button with icon)}
          ),
        ],
      ),
    );
  }
}
