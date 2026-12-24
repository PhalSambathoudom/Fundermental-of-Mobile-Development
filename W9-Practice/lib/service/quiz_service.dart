import '../model/question.dart';
import '../model/quiz.dart';
import '../model/player_answer.dart';

class QuizService {
  late Quiz quiz;

  final List<PlayerAnswer> _playerAnswers = [];

  QuizService() {
    _createQuestion();
  }

  void setPlayerAnswer(Question question, String answer) {
    _playerAnswers.add(PlayerAnswer(question: question, answer: answer));
  }

  void resetAnswers() {
    _playerAnswers.clear();
  }

  List<PlayerAnswer> get playerAnswers => List.unmodifiable(_playerAnswers);

  int get totalQuestions => quiz.questions.length;

  int get score => _playerAnswers.where((answer) => answer.isCorrect).length;

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );

    Question q2 = const Question(
      title: "Which subject is the best?",
      possibleAnswers: ["Mobile Dev", "Game Dev", 'Capstone'],
      goodAnswer: 'Mobile Dev',
    );

    Question q3 = const Question(
      title: "Why is your friend always busy?",
      possibleAnswers: ['Study', "Research", 'Cooking', 'Gay'],
      goodAnswer: 'Gay',
    );

    List<Question> myQuestions = [q1, q2, q3];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
