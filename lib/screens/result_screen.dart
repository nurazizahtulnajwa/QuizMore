import 'package:flutter/material.dart';
import 'package:quizmore_app/model/model.dart';
import 'package:quizmore_app/screens/home_screen.dart';
import 'package:quizmore_app/screens/quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  final int totalQuestions;
  final int totalCorrect;
  final int totalScore;
  final QuizSet quizSet;
  final List<int?> selectedAnswers;

  const ResultScreen({
    super.key,
    required this.totalQuestions,
    required this.totalCorrect,
    required this.totalScore,
    required this.quizSet,
    required this.selectedAnswers,
  });

  int get totalWrong => totalQuestions - totalCorrect;
  double get percentage => (totalCorrect / totalQuestions) * 100;

  // ── SPM-Style Grade ────────────────────────────────────────────────────────
  String get grade {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C+';
    if (percentage >= 40) return 'C';
    if (percentage >= 30) return 'D';
    return 'E';
  }

  String get gradeEmoji {
    if (percentage >= 80) return '🏆';
    if (percentage >= 60) return '⭐';
    if (percentage >= 40) return '👍';
    return '📖';
  }

  String get feedback {
    if (percentage >= 90) return 'Outstanding! You\'re SPM ready! 🎉';
    if (percentage >= 80) return 'Excellent work! Keep it up! 💪';
    if (percentage >= 60) return 'Good job! A little more practice! 😊';
    if (percentage >= 40) return 'Not bad! Review your mistakes! 🧐';
    return 'Keep studying! You\'ve got this! 📚';
  }

  Color get gradeColor {
    if (percentage >= 80) return Color(0xFF4CAF50);
    if (percentage >= 60) return Color(0xFF2196F3);
    if (percentage >= 40) return Color(0xFFFF9800);
    return Color(0xFFE53935);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.orange,
              Colors.yellow.shade200],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Header ──────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.arrow_back_ios_new,
                            color: Colors.white, size: 20),
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Quiz Result',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                  ],
                ),
              ),

              // ── Score Summary Card ───────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: Offset(0, 6)),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Grade badge + emoji
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(gradeEmoji,
                              style: TextStyle(fontSize: 36)),
                          SizedBox(width: 10),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 18, vertical: 6),
                            decoration: BoxDecoration(
                              color: gradeColor,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              'Grade $grade',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        feedback,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 18),
                      // Score percentage row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildScoreStat(
                            icon: Icons.check_circle_rounded,
                            iconColor: Color(0xFF4CAF50),
                            value: '$totalCorrect',
                            label: 'Correct',
                          ),
                          Container(
                            height: 50,
                            width: 1.5,
                            color: Colors.grey.shade200,
                          ),
                          _buildScoreStat(
                            icon: Icons.cancel_rounded,
                            iconColor: Color(0xFFE53935),
                            value: '$totalWrong',
                            label: 'Wrong',
                          ),
                          Container(
                            height: 50,
                            width: 1.5,
                            color: Colors.grey.shade200,
                          ),
                          _buildScoreStat(
                            icon: Icons.star_rounded,
                            iconColor: Color(0xFFFF9800),
                            value: '${percentage.toStringAsFixed(0)}%',
                            label: 'Score',
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Progress bar
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$totalCorrect out of $totalQuestions correct',
                            style: TextStyle(
                                fontSize: 12, color: Colors.black45),
                          ),
                          SizedBox(height: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: Colors.grey.shade200,
                              valueColor:
                              AlwaysStoppedAnimation<Color>(gradeColor),
                              minHeight: 10,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        QuizScreen(quizSet: quizSet),
                                  ),
                                );
                              },
                              icon: Icon(Icons.refresh_rounded, size: 18),
                              label: Text('Try Again'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Color(0xFFFF6B35),
                                side:
                                BorderSide(color: Color(0xFFFF6B35)),
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => HomeScreen()),
                                      (route) => false,
                                );
                              },
                              icon: Icon(Icons.home_rounded, size: 18),
                              label: Text('Home'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFFF6B35),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16),

              // ── Answer Review Section ────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      'Answer Review',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$totalQuestions questions',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // ── Scrollable Review List ──────────────────────────────
              Expanded(
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: quizSet.questions.length,
                  itemBuilder: (context, index) =>
                      _buildAnswerReviewCard(index),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Stat Tile ────────────────────────────────────────────────────────────
  Widget _buildScoreStat({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 26),
        SizedBox(height: 4),
        Text(value,
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.black87)),
        Text(label,
            style: TextStyle(fontSize: 12, color: Colors.black45)),
      ],
    );
  }

  // ── Per-Question Review Card ─────────────────────────────────────────────
  Widget _buildAnswerReviewCard(int qIdx) {
    final q = quizSet.questions[qIdx];
    final userAnswer = selectedAnswers[qIdx];
    final isCorrect = userAnswer == q.correctAnswerIndex;
    final isUnanswered = userAnswer == null;

    final Color cardBorderColor = isCorrect
        ? Color(0xFF4CAF50)
        : isUnanswered
        ? Color(0xFFFF9800)
        : Color(0xFFE53935);

    final Color bgColor = isCorrect
        ? Color(0xFFF1FBF2)
        : isUnanswered
        ? Color(0xFFFFF8E1)
        : Color(0xFFFFF1F1);

    String statusText = isUnanswered
        ? '⏰ Time\'s Up — Not Answered'
        : isCorrect
        ? '✅ Correct'
        : '❌ Wrong';

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question number + status badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Q${qIdx + 1}',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFFF6B35),
                  fontSize: 14,
                ),
              ),
              Container(
                padding:
                EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: cardBorderColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: cardBorderColor),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          // Question text
          Text(
            q.question,
            style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
                height: 1.4),
          ),
          SizedBox(height: 8),
          // User's answer
          if (!isUnanswered) ...[
            _buildAnswerRow(
              label: 'Your Answer:',
              answer: q.options[userAnswer!]
                  .replaceFirst(RegExp(r'^[A-D]\)\s*'), ''),
              color: isCorrect ? Color(0xFF2E7D32) : Color(0xFFC62828),
              icon: isCorrect ? Icons.check : Icons.close,
            ),
            SizedBox(height: 4),
          ],
          // Correct answer (always show if wrong or unanswered)
          if (!isCorrect)
            _buildAnswerRow(
              label: 'Correct Answer:',
              answer: q.options[q.correctAnswerIndex]
                  .replaceFirst(RegExp(r'^[A-D]\)\s*'), ''),
              color: Color(0xFF2E7D32),
              icon: Icons.check_circle,
            ),
        ],
      ),
    );
  }

  Widget _buildAnswerRow({
    required String label,
    required String answer,
    required Color color,
    required IconData icon,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 15),
        SizedBox(width: 5),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 12.5, height: 1.4),
              children: [
                TextSpan(
                    text: '$label ',
                    style: TextStyle(
                        color: Colors.black54, fontWeight: FontWeight.w500)),
                TextSpan(
                    text: answer,
                    style: TextStyle(
                        color: color, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}