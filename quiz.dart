import 'dart:io';
import 'dart:math';
import 'question.dart';

const String _kDivider = '----------------------------------';
const String _kPromptAnswer = 'Enter your answer';

/// A simple command-line quiz engine.
class Quiz {
  /// Quiz title shown to participants.
  final String title;

  /// Immutable list of questions in the quiz.
  final List<Question> questions;

  int _score = 0;

  Quiz(this.title, List<Question> questions)
      : questions = List.unmodifiable(questions) {
    if (this.questions.isEmpty) {
      throw ArgumentError('Quiz must contain at least one question');
    }
  }

  /// Start the quiz for [userName]. This orchestrates printing the welcome
  /// message, shuffling questions, presenting them, and showing results.
  void startQuiz(String userName) {
    final rng = Random();
    _printWelcome(userName);
    _score = 0;

    final shuffledQuestions = List<Question>.from(questions)..shuffle(rng);
    _runQuestions(shuffledQuestions, rng);

    showResult(userName);
  }

  void _printWelcome(String userName) {
    print('\nWelcome, $userName, to $title!');
    print(_kDivider);
  }

  void _runQuestions(List<Question> questionsToAsk, Random rng) {
    for (final q in questionsToAsk) {
      try {
        final correct = _askQuestion(q, rng);
        if (correct) _score++;
      } on FormatException catch (e) {
        // Recoverable input format issue: inform the user and continue
        print('Input error: ${e.message}. Skipping question...');
      } catch (e) {
        // If a question is malformed throw, but don't crash the whole quiz.
        print('Error presenting question: $e. Skipping...');
      }
    }
  }

  /// Presents a single [question], reads the user's choice, and returns
  /// true when the chosen answer is correct.
  bool _askQuestion(Question question, Random rng) {
    if (question.options.isEmpty) {
      throw StateError('Question has no options');
    }

    final opts = question.shuffledOptions(rng);
    print('\n${question.questionText}');
    for (var i = 0; i < opts.length; i++) {
      print('${i + 1}. ${opts[i]}');
    }

    final choice = _readUserChoice(opts.length);
    if (choice == null) {
      print('No valid answer provided. The correct answer is: ${question.correctAnswer}');
      return false;
    }

    final selected = opts[choice - 1];
    final isCorrect = question.checkAnswer(selected);
    if (isCorrect) {
      print('Correct!');
    } else {
      print('Wrong! The correct answer is: ${question.correctAnswer}');
    }
    return isCorrect;
  }

  /// Reads and validates a numeric user choice between 1 and [max].
  /// Returns `null` if input was empty/invalid after one attempt.
  int? _readUserChoice(int max) {
    stdout.write('$_kPromptAnswer (1-$max): ');
    final input = stdin.readLineSync();
    if (input == null || input.trim().isEmpty) return null;
    final parsed = int.tryParse(input.trim());
    if (parsed == null || parsed < 1 || parsed > max) {
      // Use FormatException so callers can decide how to recover
      throw FormatException('Invalid numeric choice');
    }
    return parsed;
  }

  /// Show final result to the [userName].
  void showResult(String userName) {
    print('\n$_kDivider');
    print('Quiz Completed, $userName!');
    print('Your final score: $_score / ${questions.length}');
    print(_kDivider);
  }
}
