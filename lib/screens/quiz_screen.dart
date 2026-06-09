import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:quizmore_app/model/model.dart';
import 'package:quizmore_app/screens/result_screen.dart';


class QuizScreen extends StatefulWidget {
  final QuizSet quizSet;

  const QuizScreen({super.key, required this.quizSet});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {

  // ── State Variables ──────────────────────────────────────────────────────
  int currentQuestionIndex = 0; //start dengan soalan satu (index 0)
  List<int?> selectedAnswers = [];
  int timeLeft = 30; // 30 saat 1 soalan
  Timer? _countdownTimer;
  bool hasAnswered = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Animation controller for answer selection feedback
  late AnimationController _feedbackController;
  late Animation<double> _feedbackScale;

  static const int maxTime = 30;

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    selectedAnswers = List<int?>.filled(widget.quizSet.questions.length, null);

    _feedbackController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350),
    );
    _feedbackScale = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _feedbackController, curve: Curves.elasticOut),
    );

    _startTimer();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _audioPlayer.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  // ── Timer Logic ───────────────────────────────────────────────────────────
  void _startTimer() {
    _countdownTimer?.cancel();
    setState(() {
      timeLeft = maxTime;
      hasAnswered = false;
    });
    // kurang satu saat bila masa berjalan
    _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) { timer.cancel(); return; }

      if (timeLeft > 1) {
        setState(() => timeLeft--);
      } else {
        timer.cancel();
        setState(() { timeLeft = 0; });
        if (!hasAnswered) {
          _onTimeUp(); // if user tak jawab, time up lepas tu auto gi next question
        }
      }
    });
  }

  void _onTimeUp() {
    _playSound('times_up');
    setState(() { hasAnswered = true; }); // no answer selected
    Future.delayed(Duration(milliseconds: 1800), _goToNext);
  }

  // ── Answer Selection ──────────────────────────────────────────────────────
  void _selectAnswer(int index) {
    if (hasAnswered) return;

    _countdownTimer?.cancel();

    final correctIdx = widget.quizSet.questions[currentQuestionIndex].correctAnswerIndex;
    final isCorrect = index == correctIdx;

    setState(() {
      hasAnswered = true;
      selectedAnswers[currentQuestionIndex] = index;
    });

    // Play sound feedback
    _playSound(isCorrect ? 'correct' : 'wrong');

    // Animate the card
    _feedbackController
        .forward()
        .then((_) => _feedbackController.reverse());

    // Auto-advance after showing result
    Future.delayed(Duration(milliseconds: 1600), _goToNext);
  }

  void _goToNext() {
    if (!mounted) return;
    if (currentQuestionIndex < widget.quizSet.questions.length - 1) {
      setState(() => currentQuestionIndex++);
      _startTimer();
    } else {
      _navigateToResult();
    }
  }

  void _navigateToResult() {
    int totalCorrect = 0;
    for (int i = 0; i < widget.quizSet.questions.length; i++) {
      if (selectedAnswers[i] == widget.quizSet.questions[i].correctAnswerIndex) {
        totalCorrect++;
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          totalQuestions: widget.quizSet.questions.length,
          totalCorrect: totalCorrect,
          totalScore: totalCorrect * 10,
          quizSet: widget.quizSet,
          selectedAnswers: selectedAnswers,
        ),
      ),
    );
  }

  // ── Sound Helper ──────────────────────────────────────────────────────────
  void _playSound(String soundName) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource('sounds/$soundName.mp3'));
    } catch (_) {
      // Sound files missing — continue silently
    }
  }

  // ── Colour Helpers ────────────────────────────────────────────────────────
  Color _timerColor() {
    if (timeLeft > 15) return Color(0xFF4CAF50);    // green  = safe
    if (timeLeft > 8)  return Color(0xFFFF9800);    // orange = hurry
    return Color(0xFFE53935);                        // red    = danger
  }

  Color _optionBackground(int idx, int correctIdx) {
    if (!hasAnswered) return Colors.white;
    if (idx == correctIdx) return Color(0xFF4CAF50);          // correct = green
    if (selectedAnswers[currentQuestionIndex] == idx)
      return Color(0xFFE53935);                               // wrong picked = red
    return Colors.white;                                      // others = neutral
  }

  Color _optionBorder(int idx, int correctIdx) {
    if (!hasAnswered) return Colors.grey.shade200;
    if (idx == correctIdx) return Color(0xFF2E7D32);
    if (selectedAnswers[currentQuestionIndex] == idx) return Color(0xFFC62828);
    return Colors.grey.shade200;
  }

  Color _optionText(int idx, int correctIdx) {
    if (!hasAnswered) return Colors.black87;
    if (idx == correctIdx) return Colors.white;
    if (selectedAnswers[currentQuestionIndex] == idx) return Colors.white;
    return Colors.black45;
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final question = widget.quizSet.questions[currentQuestionIndex];
    final totalQ   = widget.quizSet.questions.length;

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
              // ── App Bar ─────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        _countdownTimer?.cancel();
                        _showExitDialog(context);
                      },
                      borderRadius: BorderRadius.circular(10),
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
                    Expanded(
                      child: Text(
                        widget.quizSet.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Timer Circle
                    _buildTimerWidget(),
                  ],
                ),
              ),

              // ── Progress Bar ─────────────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${currentQuestionIndex + 1} of $totalQ',
                          style: TextStyle(color: Colors.white, fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          hasAnswered
                              ? (selectedAnswers[currentQuestionIndex] ==
                              question.correctAnswerIndex
                              ? '✅ Correct!'
                              : (selectedAnswers[currentQuestionIndex] == null
                              ? '⏰ Time\'s Up!'
                              : '❌ Wrong!'))
                              : 'Pick your answer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: (currentQuestionIndex + 1) / totalQ,
                        backgroundColor: Colors.white.withOpacity(0.3),
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 7,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Question Card + Options ──────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ScaleTransition(
                    scale: _feedbackScale,
                    child: Column(
                      children: [
                        // Question
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Question number badge
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFF6B35).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Q${currentQuestionIndex + 1}',
                                  style: TextStyle(
                                    color: Color(0xFFFF6B35),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                question.question,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                  color: Colors.black87,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16),

                        // Options
                        ...question.options.asMap().entries.map((entry) {
                          final idx = entry.key;
                          final opt = entry.value;
                          final correctIdx = question.correctAnswerIndex;
                          final isCorrect = idx == correctIdx;
                          final isSelected = selectedAnswers[currentQuestionIndex] == idx;

                          return GestureDetector(
                            onTap: () => _selectAnswer(idx),
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 280),
                              curve: Curves.easeOut,
                              margin: EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 16),
                              decoration: BoxDecoration(
                                color: _optionBackground(idx, correctIdx),
                                border: Border.all(
                                  color: _optionBorder(idx, correctIdx),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 6,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  // Option letter badge (A/B/C/D)
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: hasAnswered
                                          ? (isCorrect
                                          ? Colors.white.withOpacity(0.3)
                                          : (isSelected
                                          ? Colors.white.withOpacity(0.3)
                                          : Color(0xFFFF6B35).withOpacity(0.08)))
                                          : Color(0xFFFF6B35).withOpacity(0.12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + idx), // A,B,C,D
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                          color: hasAnswered
                                              ? (isCorrect || isSelected
                                              ? Colors.white
                                              : Colors.black38)
                                              : Color(0xFFFF6B35),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      // Strip leading "A) ", "B) " etc. since we show letter badge
                                      opt.replaceFirst(RegExp(r'^[A-D]\)\s*'), ''),
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w500,
                                        color: _optionText(idx, correctIdx),
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                  // Feedback icon
                                  if (hasAnswered && isCorrect)
                                    Icon(Icons.check_circle_rounded,
                                        color: Colors.white, size: 22),
                                  if (hasAnswered && isSelected && !isCorrect)
                                    Icon(Icons.cancel_rounded,
                                        color: Colors.white, size: 22),
                                ],
                              ),
                            ),
                          );
                        }),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Timer Widget ─────────────────────────────────────────────────────────
  Widget _buildTimerWidget() {
    final pct = timeLeft / maxTime;
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: pct,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(_timerColor()),
            strokeWidth: 4.5,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$timeLeft',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Exit Confirmation Dialog ─────────────────────────────────────────────
  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Leave Quiz?',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: Text(
            'Your progress will be lost if you leave now.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Keep Going',
                style: TextStyle(color: Color(0xFFFF6B35))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);  // close dialog
              Navigator.pop(context);  // go back
            },
            child: Text('Leave', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}