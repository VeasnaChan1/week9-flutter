import 'choice.dart';

class Question {
  // add id to question
  final String id;  // q1

  final String title;
  final List<Choice> possibleAnswers;
  final String goodAnswerId;

  const Question({
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswerId, required this.id,
  });
}
