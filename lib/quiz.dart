import 'package:flutter/material.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
  }

  //Quiz class or quiz.dart gives the background color of the app and the activeScreen(startScreen{which consists if Flutter Image and buttons })
  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(
      switchScreen,
    ); /*1.this means that switchScreen has not been initialed till now
    2. screenWidget still points to StartScreen;
    3. we need to pass a function to StartScreen so that we know that when onPressed in tapped(initiated) then and then only switchScreen will be activated
    This is known as Lifting Up and function callback {very IMPORTANT}*/
    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer,);
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 78, 13, 154),
                const Color.fromARGB(255, 107, 15, 166),
              ],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
