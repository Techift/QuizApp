import 'dart:math';

/// A single quiz question.
///
/// Fields are immutable. Use [shuffledOptions] to get a randomized
/// options list for display without mutating the original options.
class Question {
  /// The question text shown to the user.
  final String questionText;

  /// The list of answer options. Must contain at least one element.
  final List<String> options;

  /// The correct answer text. It should be equal to one element of [options].
  final String correctAnswer;

  Question(this.questionText, List<String> options, this.correctAnswer)
      : options = List.unmodifiable(options) {
    if (this.options.isEmpty) {
      throw ArgumentError('Question must have at least one option');
    }
    if (!this.options.contains(correctAnswer)) {
      throw ArgumentError('correctAnswer must be one of the options');
    }
  }

  /// Returns true when [userAnswer] matches the correct answer (case-insensitive).
  bool checkAnswer(String userAnswer) {
    return userAnswer.trim().toLowerCase() == correctAnswer.toLowerCase();
  }

  /// Returns a shuffled copy of the options list.
  ///
  /// Provide an optional [random] to make shuffling deterministic for testing.
  List<String> shuffledOptions([Random? random]) {
    final rng = random ?? Random();
    final copy = List<String>.from(options);
    copy.shuffle(rng);
    return copy;
  }
}
