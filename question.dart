class Question {
  String questionText;
  List<String> options;
  String correctAnswer;

  Question(this.questionText, this.options, this.correctAnswer);

  bool checkAnswer(String userAnswer) {
    return userAnswer.toLowerCase() == correctAnswer.toLowerCase();
  }
}
