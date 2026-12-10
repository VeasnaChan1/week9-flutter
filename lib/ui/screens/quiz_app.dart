import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'result/result_screen.dart';
import 'questions/question_screen.dart';

enum Screen { welcome, question, result }

QuizService quizService = QuizService([]);

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.welcome;
  // store index of the questions
  int currentQuestionIndex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentScreen = Screen.question;
    });
  }

  void onAnswerSelected(String choiceId) {
    // todo: Navigate to the next question
    final questions = widget.quizService.quiz.questions;
    final currentQuestion = questions[currentQuestionIndex];

    widget.quizService.setPlayerAnswer(currentQuestion.id, choiceId);

    setState(() {
      if (currentQuestionIndex + 1 < questions.length) {
        currentQuestionIndex++;
      } else {
        currentScreen = Screen.result;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    // clear all player choice in the service
    widget.quizService.playerchoice.clear();
    //reset the current index and screen
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = Screen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          // child: WelcomeScreen(
          //   title: widget.quizService.quiz.title,
          //   onStartPresssed: onStartPressed,
          // ),
          child: _buildWidgetbasedOnScreen(currentScreen),
        ),
      ),
    );
  }

  Widget? _buildWidgetbasedOnScreen(Screen currentScreen) {
    switch (currentScreen) {
      case Screen.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
      case Screen.question:
        return QuestionScreen(
          onAnswerSelected: onAnswerSelected,
          question: widget.quizService.quiz.questions[currentQuestionIndex],
        );
      case Screen.result:
        return ResultScreen(
          onReStartPressed: onReStartPressed,
          score: widget.quizService.calculateScore(),
          total: widget.quizService.quiz.questions.length,
        );
    }
  }
}
