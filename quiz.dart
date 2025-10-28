import 'dart:io';
import 'question.dart';

class Quiz {
  String title;
  List<Question> questions;
  int score = 0;

  Quiz(this.title, this.questions);

  // ✅ Start the quiz
  void startQuiz(String userName) {
    print("\nWelcome, $userName, to $title!");
    print("----------------------------------");

    score = 0; // reset score every time quiz starts

    for (var q in questions) {
      print("\n${q.questionText}");
      for (int i = 0; i < q.options.length; i++) {
        print("${i + 1}. ${q.options[i]}");
      }

      stdout.write("Enter your answer (1-${q.options.length}): ");
      String? input = stdin.readLineSync();

      if (input != null) {
        int choice = int.tryParse(input) ?? 0;
        if (choice > 0 && choice <= q.options.length) {
          String selectedAnswer = q.options[choice - 1];
          if (q.checkAnswer(selectedAnswer)) {
            print("Correct!");
            score++;
          } else {
            print("Wrong! The correct answer is: ${q.correctAnswer}");
          }
        } else {
          print("Invalid choice! Skipping question...");
        }
      }
    }

    showResult(userName);
  }

  // ✅ Show final result
  void showResult(String userName) {
    print("\n----------------------------------");
    print("Quiz Completed, $userName!");
    print("Your final score: $score / ${questions.length}");
    print("----------------------------------");
  }
}
