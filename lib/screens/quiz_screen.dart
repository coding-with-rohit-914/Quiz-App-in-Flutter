import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/quiz_result.dart';
import '../services/quiz_service.dart';
import '../widgets/progress_bar.dart';
import '../widgets/question_card.dart';
import '../widgets/answer_card.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> questions;
  int currentQuestionIndex = 0;
  List<int?> userAnswers = [];
  bool isAnswered = false;

  @override
  void initState() {
    super.initState();
    questions = QuizService.getQuestions();
    userAnswers = List<int?>.filled(questions.length, null);
  }

  void handleAnswer(int selectedIndex) {
    if (!isAnswered) {
      setState(() {
        userAnswers[currentQuestionIndex] = selectedIndex;
        isAnswered = true;
      });
    }
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isAnswered = false;
      });
    } else {
      // Quiz completed
      final result = QuizResult(
        totalQuestions: questions.length,
        correctAnswers: QuizService.calculateScore(questions, userAnswers),
        score: QuizService.calculateScore(questions, userAnswers),
        timestamp: DateTime.now(),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(result: result),
        ),
      );
    }
  }

  void previousQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
        isAnswered = userAnswers[currentQuestionIndex] != null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ProgressBar(progress: progress),
            const SizedBox(height: 24),
            QuestionCard(
              questionNumber: currentQuestionIndex + 1,
              totalQuestions: questions.length,
              questionText: question.questionText,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  return AnswerCard(
                    option: question.options[index],
                    index: index,
                    isSelected: userAnswers[currentQuestionIndex] == index,
                    isCorrect: index == question.correctAnswerIndex,
                    isAnswered: isAnswered,
                    onTap: () => handleAnswer(index),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                if (currentQuestionIndex > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousQuestion,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Previous'),
                    ),
                  ),
                if (currentQuestionIndex > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isAnswered ? nextQuestion : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      currentQuestionIndex == questions.length - 1
                          ? 'Finish Quiz'
                          : 'Next Question',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
