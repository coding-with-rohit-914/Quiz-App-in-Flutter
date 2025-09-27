import '../models/question.dart';

class QuizService {
  static List<Question> getQuestions() {
    return [
      Question(
        id: '1',
        questionText: 'What is the capital of France?',
        options: ['London', 'Berlin', 'Paris', 'Madrid'],
        correctAnswerIndex: 2,
      ),
      Question(
        id: '2',
        questionText: 'Which programming language is used for Flutter?',
        options: ['Java', 'Dart', 'Python', 'JavaScript'],
        correctAnswerIndex: 1,
      ),
      Question(
        id: '3',
        questionText: 'What is the largest planet in our solar system?',
        options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
        correctAnswerIndex: 2,
      ),
      Question(
        id: '4',
        questionText: 'Who painted the Mona Lisa?',
        options: [
          'Vincent van Gogh',
          'Pablo Picasso',
          'Leonardo da Vinci',
          'Michelangelo'
        ],
        correctAnswerIndex: 2,
      ),
      Question(
        id: '5',
        questionText: 'What is the chemical symbol for gold?',
        options: ['Go', 'Gd', 'Au', 'Ag'],
        correctAnswerIndex: 2,
      ),
      Question(
        id: '6',
        questionText: 'Which year was Flutter first released?',
        options: ['2015', '2017', '2018', '2020'],
        correctAnswerIndex: 1,
      ),
      Question(
        id: '7',
        questionText: 'What is the smallest prime number?',
        options: ['0', '1', '2', '3'],
        correctAnswerIndex: 2,
      ),
      Question(
        id: '8',
        questionText: 'Which company developed Flutter?',
        options: ['Microsoft', 'Google', 'Apple', 'Facebook'],
        correctAnswerIndex: 1,
      ),
      Question(
        id: '9',
        questionText: 'What is the main building block of Flutter UIs?',
        options: ['Components', 'Widgets', 'Views', 'Elements'],
        correctAnswerIndex: 1,
      ),
      Question(
        id: '10',
        questionText: 'Which widget is used for responsive layouts?',
        options: ['Container', 'Column', 'Row', 'Flexible'],
        correctAnswerIndex: 3,
      ),
    ];
  }

  static bool validateAnswer(Question question, int selectedIndex) {
    return selectedIndex == question.correctAnswerIndex;
  }

  static int calculateScore(List<Question> questions, List<int?> userAnswers) {
    int score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] != null &&
          userAnswers[i] == questions[i].correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }
}
