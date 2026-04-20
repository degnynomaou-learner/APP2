import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../data/baoule_data.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';

class WordMatchScreen extends StatefulWidget {
  const WordMatchScreen({super.key});

  @override
  State<WordMatchScreen> createState() => _WordMatchScreenState();
}

class _WordMatchScreenState extends State<WordMatchScreen> {
  late List<WordMatchCard> _cards;
  int? _firstFlipped;
  int _moves = 0;
  int _matches = 0;
  int _seconds = 0;
  Timer? _timer;
  bool _locked = false;
  bool _gameOver = false;

  static const int _pairCount = 6;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    final words = List.from(BaouleData.dictionary)..shuffle();
    final picked = words.take(_pairCount).toList();

    _cards = [];
    for (final w in picked) {
      _cards.add(WordMatchCard(id: w.id, text: w.baoule, isBaoule: true));
      _cards.add(WordMatchCard(id: w.id, text: w.french, isBaoule: false));
    }
    _cards.shuffle();

    _moves = 0;
    _matches = 0;
    _seconds = 0;
    _firstFlipped = null;
    _locked = false;
    _gameOver = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_gameOver) setState(() => _seconds++);
    });
  }

  void _onTap(int index) {
    if (_locked || _gameOver) return;
    final card = _cards[index];
    if (card.isFlipped || card.isMatched) return;

    setState(() => card.isFlipped = true);

    if (_firstFlipped == null) {
      _firstFlipped = index;
    } else {
      _moves++;
      final first = _cards[_firstFlipped!];
      _locked = true;

      if (first.id == card.id && first.isBaoule != card.isBaoule) {
        // Match!
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          setState(() {
            first.isMatched = true;
            card.isMatched = true;
            _matches++;
            _firstFlipped = null;
            _locked = false;
            if (_matches == _pairCount) _onWin();
          });
        });
      } else {
        // No match
        Future.delayed(const Duration(milliseconds: 900), () {
          if (!mounted) return;
          setState(() {
            first.isFlipped = false;
            card.isFlipped = false;
            _firstFlipped = null;
            _locked = false;
          });
        });
      }
    }
  }

  void _onWin() {
    _gameOver = true;
    _timer?.cancel();
    final score = (_pairCount * 100 - _moves * 5).clamp(0, 1000);
    context.read<AppProvider>().recordGameScore('word_match', score);
    _showWinDialog(score);
  }

  void _showWinDialog(int score) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 64)),
            const Text('Félicitations !',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 16),
            _WinRow('Paires trouvées', '$_pairCount/$_pairCount', Icons.check_circle_rounded, AppTheme.success),
            const SizedBox(height: 8),
            _WinRow('Coups', '$_moves', Icons.touch_app_rounded, AppTheme.primary),
            const SizedBox(height: 8),
            _WinRow('Temps', '${_seconds}s', Icons.timer_rounded, const Color(0xFF3498DB)),
            const SizedBox(height: 8),
            _WinRow('Score', '$score pts', Icons.star_rounded, AppTheme.xpColor),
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
                  onPressed: () { Navigator.pop(context); setState(_initGame); },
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Correspondance de Mots'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                const Icon(Icons.timer_rounded, size: 18),
                const SizedBox(width: 4),
                Text('${_seconds}s', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                const Icon(Icons.touch_app_rounded, size: 18),
                const SizedBox(width: 4),
                Text('$_moves', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppTheme.primary.withAlpha(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$_matches/$_pairCount paires trouvées',
                    style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600)),
                const Text('Trouvez les paires Baoulé ↔ Français',
                    style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.85,
                ),
                itemCount: _cards.length,
                itemBuilder: (_, i) => _MatchCard(
                  card: _cards[i],
                  onTap: () => _onTap(i),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  final WordMatchCard card;
  final VoidCallback onTap;
  const _MatchCard({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final revealed = card.isFlipped || card.isMatched;
    Color bg = revealed
        ? (card.isMatched
            ? AppTheme.success
            : (card.isBaoule ? AppTheme.primary : const Color(0xFF3498DB)))
        : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: revealed ? Colors.transparent : Colors.grey.shade300,
            width: 1.5,
          ),
          boxShadow: [BoxShadow(color: bg.withAlpha(80), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Center(
          child: revealed
              ? Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(card.isBaoule ? '🌍' : '🇫🇷', style: const TextStyle(fontSize: 18)),
                      const SizedBox(height: 6),
                      Text(
                        card.text,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                )
              : const Icon(Icons.question_mark_rounded, color: Colors.grey, size: 32),
        ),
      ),
    );
  }
}

class _WinRow extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const _WinRow(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: color.withAlpha(20), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
          const Spacer(),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
