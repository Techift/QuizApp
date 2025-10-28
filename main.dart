import 'dart:io';
import 'quiz.dart';
import 'question.dart';

const String _kEnterName = 'Enter your name: ';
const String _kPlayAgainPrompt = '\nDo you want to take the quiz again? (yes/no): ';

/// Build and return the question bank used by the quiz.
List<Question> buildQuestionBank() {
  return [
    Question('What color is the sky on a clear day?', ['Blue', 'Green', 'Red', 'Yellow'], 'Blue'),
    Question('How many days are in a week?', ['5', '6', '7', '8'], '7'),
    Question('What is the first month of the year?', ['January', 'March', 'May', 'December'], 'January'),
    Question("Which animal is known as the 'King of the Jungle'?", ['Elephant', 'Tiger', 'Lion', 'Giraffe'], 'Lion'),
    Question('What do we drink that comes from cows?', ['Juice', 'Milk', 'Water', 'Tea'], 'Milk'),
    Question('Which shape has three sides?', ['Square', 'Triangle', 'Rectangle', 'Circle'], 'Triangle'),
    Question('What do bees make?', ['Honey', 'Milk', 'Water', 'Bread'], 'Honey'),
    Question('How many legs does a cat have?', ['2', '3', '4', '5'], '4'),
    Question('Which planet do we live on?', ['Mars', 'Venus', 'Earth', 'Jupiter'], 'Earth'),
    Question('Which fruit is yellow and curved?', ['Apple', 'Banana', 'Orange', 'Grapes'], 'Banana'),
    Question('Which gas do humans breathe in to stay alive?', ['Oxygen', 'Carbon Dioxide', 'Hydrogen', 'Nitrogen'], 'Oxygen'),
    Question('How many letters are in the English alphabet?', ['24', '25', '26', '27'], '26'),
    Question('What do you call a baby dog?', ['Kitten', 'Puppy', 'Cub', 'Calf'], 'Puppy'),
    Question('What is 5 + 3?', ['6', '7', '8', '9'], '8'),
    Question("What is the opposite of 'hot'?", ['Warm', 'Cold', 'Cool', 'Mild'], 'Cold'),
    Question('Which season comes after summer?', ['Winter', 'Spring', 'Autumn', 'Rainy'], 'Autumn'),
    Question('What do we use to cut paper?', ['Fork', 'Knife', 'Scissors', 'Ruler'], 'Scissors'),
    Question('How many continents are there in the world?', ['5', '6', '7', '8'], '7'),
    Question('Which animal gives us wool?', ['Goat', 'Cow', 'Sheep', 'Horse'], 'Sheep'),
    Question('Which day comes after Friday?', ['Saturday', 'Sunday', 'Thursday', 'Monday'], 'Saturday'),
  ];
}

void main() {
  final questionList = buildQuestionBank();

  // Create a quiz object
  final quiz = Quiz('General Knowledge Quiz', questionList);

  // Ask for user's name
  stdout.write(_kEnterName);
  final rawName = stdin.readLineSync();
  final userName = (rawName == null || rawName.trim().isEmpty) ? 'Player' : rawName.trim();

  var playAgain = true;

  while (playAgain) {
    quiz.startQuiz(userName);

    stdout.write(_kPlayAgainPrompt);
    final again = stdin.readLineSync();

    if (again == null || again.toLowerCase() != 'yes') {
      playAgain = false;
      print('\nThanks for playing, $userName! 👋🏽');
    }
  }
}
