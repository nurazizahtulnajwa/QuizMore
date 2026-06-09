class Category {
  final String name;
  final String image;
  final List<QuizSet> quizSets;

  Category({required this.name, required this.image, required this.quizSets});

  int get totalQuestions =>
      quizSets.fold(0, (sum, set) => sum + set.questions.length);
}

class QuizSet {
  final String name;
  final List<Question> questions;

  QuizSet({required this.name, required this.questions});
}

class Question {
  String question;
  List<String> options;
  int correctAnswerIndex; // Index of the correct answer in options list

  Question(this.question, this.options, this.correctAnswerIndex);
}