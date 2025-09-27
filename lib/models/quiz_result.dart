class QuizResult {
  final int totalQuestions;
  final int correctAnswers;
  final int score;
  final DateTime timestamp;

  QuizResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.score,
    required this.timestamp,
  });

  double get percentage => (correctAnswers / totalQuestions) * 100;

  String get performance {
    if (percentage >= 90) return 'Excellent!';
    if (percentage >= 70) return 'Good Job!';
    if (percentage >= 50) return 'Not Bad!';
    return 'Keep Practicing!';
  }
}
