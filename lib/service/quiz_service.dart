import '../model/question.dart';
import '../model/quiz.dart';
import '../model/choice.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
      Choice c1 = Choice(id: "q1_a", text: "ronan");
      Choice c2 = Choice(id: "q1_b", text: "hongly");
      Choice c3 = Choice(id: "q1_c", text: "leangsiv");

    Question q1 = Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: [c1, c2, c3],
      goodAnswerId: "q1_a",
    );

      Choice c4 = Choice(id: "q2_a", text: "blue");
      Choice c5 = Choice(id: "q2_b", text: "red");
      Choice c6 = Choice(id: "q2_c", text: "green");

    Question q2 = Question(
      id: 'q2',
      title: "Which color is the best?",
      possibleAnswers: [c4, c5, c6],
      goodAnswerId: 'q2_a',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
