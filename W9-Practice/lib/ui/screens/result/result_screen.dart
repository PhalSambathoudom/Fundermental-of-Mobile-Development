import 'package:flutter/material.dart';

import '../../../model/player_answer.dart';
import '../../widgets/app_button.dart';
import '../../widgets/question_result.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.onReStartPressed,
    required this.score,
    required this.totalQuestions,
    required this.playerAnswers,
  });

  final VoidCallback onReStartPressed;
  final int score;
  final int totalQuestions;
  final List<PlayerAnswer> playerAnswers;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          Text(
            "You got $score on $totalQuestions questions",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          const SizedBox(height: 30),
          for (final playerAnswer in playerAnswers)
            QuestionResult(playerAnswer: playerAnswer),
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
