import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../app_theme.dart';
import '../../data/baoule_data.dart';
import '../../models/models.dart';

class ScrabbleScreen extends StatefulWidget {
  const ScrabbleScreen({super.key});

  @override
  State<ScrabbleScreen> createState() => _ScrabbleScreenState();
}

class _ScrabbleScreenState extends State<ScrabbleScreen> {
  late List<BaouleWord> _wordList;
  int _wordIndex = 0;
  late List<String> _shuffledLetters;
  List<String> _arranged = [];
  List<bool> _used = [];
  int _score = 0;
  int _streak = 0;
  bool _showHint = false;
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
    _wordList = List.from(BaouleData.gameWords)..shuffle();
    _loadWord();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('fr-FR');
      await _tts.setSpeechRate(0.4);
    } catch (_) {}
  }

  void _loadWord() {
    if (_wordIndex >= _wordList.length) {
      _wordList.shuffle();
      _wordIndex = 0;
    }
    final word = _wordList[_wordIndex];
    final letters = word.baoule.toUpperCase().split('');
    letters.shuffle(Random());
    setState(() {
      _shuffledLetters = letters;
      _arranged = [];
      _used = List.filled(letters.length, false);
      _showHint = false;
    });
  }

  BaouleWord get _currentWord => _wordList[_wordIndex % _wordList.length];

  void _tapLetter(int index) {
    if (_used[index]) return;
    setState(() {
      _arranged.add(_shuffledLetters[index]);
      _used[index] = true;
    });
    _checkAnswer();
  }

  void _removeLast() {
    if (_arranged.isEmpty) return;
    final lastLetter = _arranged.last;
    // Find the last used index with this letter
    int removeIdx = -1;
    for (int i = _used.length - 1; i >= 0; i--) {
      if (_used[i] && _shuffledLetters[i] == lastLetter) {
        removeIdx = i;
        break;
      }
    }
    if (removeIdx >= 0) {
      setState(() {
        _arranged.removeLast();
        _used[removeIdx] = false;
      });
    }
  }

  void _checkAnswer() {
    final answer = _arranged.join();
    final target = _currentWord.baoule.toUpperCase();
    if (answer == target) {
      final pts = 20 + _streak * 5;
      _score += pts;
      _streak++;
      _tts.speak(_currentWord.baoule).catchError((_) {});
      _showSuccess(pts);
    }
  }

  void _showSuccess(int pts) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('✅', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 8),
            Text(_currentWord.baoule,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            const SizedBox(height: 4),
            Text('= ${_currentWord.french}',
                style: const TextStyle(fontSize: 16, color: AppTheme.textMedium)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.xpColor.withAlpha(30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('+$pts points ! (série: $_streak)',
                  style: const TextStyle(color: AppTheme.xpColor, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => _wordIndex++);
                _loadWord();
              },
              child: const Text('Mot suivant'),
            ),
          ),
        ],
      ),
    );
  }

  void _skip() {
    _streak = 0;
    setState(() => _wordIndex++);
    _loadWord();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final word = _currentWord;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scrabble Baoulé'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: AppTheme.accent, size: 18),
                const SizedBox(width: 4),
                Text('$_score', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Score + streak banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppTheme.primary.withAlpha(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Score : $_score pts',
                    style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600)),
                if (_streak > 1)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.xpColor.withAlpha(30),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('🔥 Série x$_streak',
                        style: const TextStyle(color: AppTheme.xpColor, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Hint card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE74C3C), Color(0xFFC0392B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Text('Trouvez le mot Baoulé pour :',
                            style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 12),
                        Text(word.french,
                            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        if (_showHint)
                          Text('[${word.phonetic}]',
                              style: const TextStyle(color: Colors.white70, fontSize: 16, fontStyle: FontStyle.italic)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton.icon(
                              onPressed: () => _tts.speak(word.baoule).catchError((_) {}),
                              icon: const Icon(Icons.volume_up_rounded, color: Colors.white70, size: 18),
                              label: const Text('Écouter', style: TextStyle(color: Colors.white70)),
                            ),
                            TextButton.icon(
                              onPressed: () => setState(() => _showHint = !_showHint),
                              icon: const Icon(Icons.lightbulb_rounded, color: Colors.white70, size: 18),
                              label: const Text('Indice', style: TextStyle(color: Colors.white70)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Answer area
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 70),
                    child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.primary, width: 2),
                      boxShadow: [BoxShadow(color: AppTheme.primary.withAlpha(30), blurRadius: 8)],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            children: _arranged.isEmpty
                                ? [const Text('Appuyez sur les lettres...',
                                    style: TextStyle(color: AppTheme.textLight, fontSize: 15))]
                                : _arranged.map((l) => _LetterTile(letter: l, color: AppTheme.primary)).toList(),
                          ),
                        ),
                        if (_arranged.isNotEmpty)
                          IconButton(
                            onPressed: _removeLast,
                            icon: const Icon(Icons.backspace_rounded, color: AppTheme.primary),
                          ),
                      ],
                    ),
                  ),
                  ),
                  const SizedBox(height: 12),
                  // Letter count hint
                  Text('${word.baoule.length} lettres',
                      style: const TextStyle(color: AppTheme.textLight, fontSize: 13)),
                  const SizedBox(height: 20),

                  // Shuffled letters
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: List.generate(_shuffledLetters.length, (i) => GestureDetector(
                      onTap: () => _tapLetter(i),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: _used[i] ? 0.25 : 1.0,
                        child: _LetterTile(
                          letter: _shuffledLetters[i],
                          color: _used[i] ? Colors.grey : const Color(0xFFE74C3C),
                          size: 48,
                        ),
                      ),
                    )),
                  ),
                  const SizedBox(height: 30),

                  // Skip button
                  TextButton(
                    onPressed: _skip,
                    child: const Text('Passer ce mot →',
                        style: TextStyle(color: AppTheme.textLight, fontSize: 14)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LetterTile extends StatelessWidget {
  final String letter;
  final Color color;
  final double size;
  const _LetterTile({required this.letter, required this.color, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: color.withAlpha(80), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Center(
        child: Text(letter,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: size * 0.45)),
      ),
    );
  }
}

