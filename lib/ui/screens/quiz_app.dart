import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'result/result_screen.dart';
import 'questions/question_screen.dart';


enum Screen {welcome, question, result}

QuizService quizService = QuizService();

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.welcome;



  void onStartPressed() {
    // todo: Navigate to the question screen
    print(widget.quizService.quiz.questions[0].possibleAnswers);    
    setState(() {
      currentScreen = Screen.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    currentScreen = Screen.welcome;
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
        return WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed,);
      case Screen.question:
        return QuestionScreen(onAnswerSelected: onAnswerSelected, question: widget.quizService.quiz.questions[0],);
      case Screen.result: 
        return ResultScreen(onReStartPressed: onReStartPressed);
    }
  }
}
