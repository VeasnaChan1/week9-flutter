import 'package:flutter/material.dart';
import 'service/quiz_service.dart';
import 'ui/screens/quiz_app.dart';

void main() {
 // 1- Create the service
 QuizService quizService = QuizService([]);
  

  // q2 we pass the service to the ui via it's constructor
  runApp(QuizApp(quizService: quizService));
}
