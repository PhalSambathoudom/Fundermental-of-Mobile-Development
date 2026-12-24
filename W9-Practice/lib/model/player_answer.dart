import 'question.dart';

class PlayerAnswer {
  final Question question;
  final String answer;

  const PlayerAnswer({required this.question, required this.answer});

  bool get isCorrect => answer == question.goodAnswer;
}
