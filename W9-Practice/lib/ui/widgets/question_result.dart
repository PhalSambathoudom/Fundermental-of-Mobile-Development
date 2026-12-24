import 'package:flutter/material.dart';

import '../../model/player_answer.dart';
import '../theme/theme.dart';

class QuestionResult extends StatelessWidget {
  const QuestionResult({super.key, required this.playerAnswer});

  final PlayerAnswer playerAnswer;

  @override
  Widget build(BuildContext context) {
    final isCorrect = playerAnswer.isCorrect;
    final color = isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          foregroundColor: Colors.white,
          child: Icon(isCorrect ? Icons.check : Icons.close),
        ),
        title: Text(
          playerAnswer.question.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your answer: ${playerAnswer.answer}",
              style: TextStyle(color: color),
            ),
            if (!isCorrect)
              Text("Right answer: ${playerAnswer.question.goodAnswer}"),
          ],
        ),
      ),
    );
  }
}
