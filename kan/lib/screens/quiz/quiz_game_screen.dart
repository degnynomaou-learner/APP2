import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';

class QuizGameScreen extends StatefulWidget {
  final List<QuizQuestion> questions;
  final String title;
  const QuizGameScreen({super.key, required this.questions, required this.title});

  @override
  State<QuizGameScreen> createState() => _QuizGameScreenState();
}

class _QuizGameScreenState extends State<QuizGameScreen> with TickerProviderStateMixin {
  int _current = 0;
  int _score = 0;
  int _selectedIndex = -1;
  bool _answered = false;
  int _timeLeft = 20;
  Timer? _timer;
  late List<QuizQuestion> _shuffled;
  late AnimationController _feedbackController;
  late Animation<double> _feedbackAnim;

  @override
  void initState() {
    super.initState();
    _shuffled = List.from(widget.questions)..shuffle();
    if (_shuffled.length > 10) _shuffled = _shuffled.take(10).toList();
    _feedbackController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _feedbackAnim = CurvedAnimation(parent: _feedbackController, curve: Curves.elasticOut);
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _timeLeft = 20);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() => _timeLeft--);
      if (_timeLeft <= 0) {
        t.cancel();
        if (!_answered) _answer(-1);
      }
    });
  }

  void _answer(int idx) {
    if (_answered) return;
    _timer?.cancel();
    setState(() {
      _selectedIndex = idx;
      _answered = true;
      if (idx == _shuffled[_current].correctIndex) _score++;
    });
    _feedbackController.forward(from: 0);
  }

  void _next() {
    if (_current < _shuffled.length - 1) {
      setState(() {
        _current++;
        _selectedIndex = -1;
        _answered = false;
      });
      _feedbackController.reset();
      _startTimer();
    } else {
      _finish();
    }
  }

  void _finish() {
    _timer?.cancel();
    final category = widget.questions.isNotEmpty ? widget.questions.first.category : 'Tous';
    context.read<AppProvider>().recordQuizResult(category, _score, _shuffled.length);
    _showResults();
  }

  void _showResults() {
    final pct = _score / _shuffled.length;
    String emoji = pct >= 0.8 ? '🏆' : pct >= 0.6 ? '👍' : pct >= 0.4 ? '📚' : '💪';
    String msg = pct >= 0.8 ? 'Excellent !' : pct >= 0.6 ? 'Bien joué !' : pct >= 0.4 ? 'Continuez !' : 'Ne lâchez pas !';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 64)),
            const SizedBox(height: 12),
            Text(msg, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 16),
            _ResultRow('Score', '$_score / ${_shuffled.length}', Icons.quiz_rounded, AppTheme.primary),
            const SizedBox(height: 8),
            _ResultRow('Précision', '${(pct * 100).round()}%', Icons.percent_rounded, AppTheme.secondary),
            const SizedBox(height: 8),
            _ResultRow('XP gagnés', '+${_score * 10} XP', Icons.star_rounded, AppTheme.xpColor),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () { Navigator.pop(context); Navigator.pop(context); },
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: AppTheme.primary)),
                  child: const Text('Quitter'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() { _current = 0; _score = 0; _selectedIndex = -1; _answered = false; });
                    _shuffled.shuffle();
                    _startTimer();
                  },
                  child: const Text('Rejouer'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _shuffled[_current];
    final timerColor = _timeLeft > 10 ? AppTheme.success : _timeLeft > 5 ? AppTheme.xpColor : AppTheme.error;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('$_score/$_current',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress + timer
          LinearProgressIndicator(
            value: (_current + 1) / _shuffled.length,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
            minHeight: 6,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Question ${_current + 1}/${_shuffled.length}',
                    style: const TextStyle(color: AppTheme.textLight, fontWeight: FontWeight.w600)),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: timerColor.withAlpha(30),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: timerColor, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.timer_rounded, color: timerColor, size: 16),
                      const SizedBox(width: 4),
                      Text('$_timeLeft s', style: TextStyle(color: timerColor, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Question card
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(q.category,
                              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(height: 16),
                        Text(q.question,
                            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(q.options.length, (i) => _OptionButton(
                    text: q.options[i],
                    index: i,
                    selected: _selectedIndex,
                    correct: _answered ? q.correctIndex : -1,
                    answered: _answered,
                    onTap: () => _answer(i),
                    anim: _feedbackAnim,
                  )),
                  if (_answered) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.lightbulb_rounded, color: Colors.blue, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(q.explanation,
                                style: const TextStyle(color: AppTheme.textMedium, fontSize: 13)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _next,
                        child: Text(_current < _shuffled.length - 1 ? 'Question suivante' : 'Voir les résultats'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  final String text;
  final int index, selected, correct;
  final bool answered;
  final VoidCallback onTap;
  final Animation<double> anim;

  const _OptionButton({
    required this.text, required this.index, required this.selected,
    required this.correct, required this.answered, required this.onTap, required this.anim,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = Colors.grey.shade300;
    Color textColor = AppTheme.textDark;
    IconData? icon;

    if (answered) {
      if (index == correct) {
        bg = AppTheme.success.withAlpha(25);
        border = AppTheme.success;
        textColor = AppTheme.success;
        icon = Icons.check_circle_rounded;
      } else if (index == selected) {
        bg = AppTheme.error.withAlpha(25);
        border = AppTheme.error;
        textColor = AppTheme.error;
        icon = Icons.cancel_rounded;
      }
    } else if (index == selected) {
      bg = AppTheme.primary.withAlpha(25);
      border = AppTheme.primary;
      textColor = AppTheme.primary;
    }

    return ScaleTransition(
      scale: (answered && index == correct) ? anim : const AlwaysStoppedAnimation(1.0),
      child: GestureDetector(
        onTap: answered ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border, width: 1.5),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 4)],
          ),
          child: Row(
            children: [
              Expanded(child: Text(text, style: TextStyle(color: textColor, fontSize: 15, fontWeight: FontWeight.w600))),
              if (icon != null) Icon(icon, color: textColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const _ResultRow(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
          const Spacer(),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
