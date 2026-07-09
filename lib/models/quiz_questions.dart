// The class here also acts just like a class in C++ where it is a user defined data type
// in order to access this class simple QuizQuestion('text',['answer1','answer2','answer3'])
class QuizQuestion {
  const QuizQuestion(this.text, this.answers);
  final String text;
  final List<String> answers;
  List<String> getShuffledAnswers() {
    final shuffledList = List.of(answers);//List.of copies the value of whatever inside it(answer) into another list
    shuffledList.shuffle();//shuffles the list
    return shuffledList;
  }
}
