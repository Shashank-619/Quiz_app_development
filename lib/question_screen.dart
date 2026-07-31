// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/quiz_questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer,});
  //since the constructor function is in the State class we have assign the void Function onSelectAnswer in here
  final void Function(String answer)
  onSelectAnswer; //this is to state up from the quiz class and it will catch chooseAnswer
  //since this is stateful widget and FUnction onselectAnswer is assigned here
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();//using '_' with any method or any variable will make it private{something which can be used in that class particularly only}
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;
  void answerQuestion(String selectedAnswer) {
    //extra property provided by dart when we want to access something which is the Stateful class 
    widget.onSelectAnswer(
      selectedAnswer,
    ); //since onSelectAnswer was defines in StatefulWidget, to acquire it in State class "widget." is used
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion =
        questions[currentQuestionIndex]; //questions is from questions.dart
    return SizedBox(
      width: double
          .infinity, //Using only COlumn(Container) would make the UI render only a Column(a small container in this case), however using SizedBox here we can extend the Screen to a toal width of the entire screen
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment
              .center, //mainAxis is along the column so MainAxisAlignment.center already centres it
          crossAxisAlignment: CrossAxisAlignment.stretch,    
          children: [
            Text(
              currentQuestion.text,
              style: GoogleFonts.lato(
                //the Textstyle is replaved with Google gont GoogleFont.workSans
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ...currentQuestion.getShuffledAnswers().map((answer) {//map always has double parenthesis the entire return statement has to be included inside of the map 
              return AnswerButton(//AnswerButton is not a button provided by Flutter but a class(Widget) that we have defined
                answerText: answer,
                onTap: //Since onTap wants a void function
                () {
                  answerQuestion(answer);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
