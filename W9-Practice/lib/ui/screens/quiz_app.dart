import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizScreen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizScreen currentScreen = QuizScreen.welcome;

  int currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      widget.quizService.resetAnswers();
      currentQuestionIndex = 0;
      currentScreen = QuizScreen.question;
    });
  }

  void onAnswerSelected(String answer) {
    final currentQuestion =
        widget.quizService.quiz.questions[currentQuestionIndex];
    widget.quizService.setPlayerAnswer(currentQuestion, answer);

    setState(() {
      final nextIndex = currentQuestionIndex + 1;

      if (nextIndex < widget.quizService.quiz.questions.length) {
        currentQuestionIndex = nextIndex;
      } else {
        currentScreen = QuizScreen.result;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      currentScreen = QuizScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.quizService.quiz;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: switch (currentScreen) {
            QuizScreen.welcome => WelcomeScreen(
              title: quiz.title,
              onStartPresssed: onStartPressed,
            ),

            QuizScreen.question => QuestionScreen(
              question: quiz.questions[currentQuestionIndex],
              onAnswerSelected: onAnswerSelected,
            ),

            QuizScreen.result => ResultScreen(
              score: widget.quizService.score,
              totalQuestions: widget.quizService.totalQuestions,
              playerAnswers: widget.quizService.playerAnswers,
              onReStartPressed: onReStartPressed,
            ),
          },
        ),
      ),
    );
  }
}
