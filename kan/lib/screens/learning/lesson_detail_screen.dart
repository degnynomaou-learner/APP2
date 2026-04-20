import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../app_theme.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';

class LessonDetailScreen extends StatefulWidget {
  final LessonModule lesson;
  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  final PageController _pageController = PageController();
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _stt = stt.SpeechToText();
  int _currentPage = 0;
  bool _showFrench = false;
  bool _completed = false;
  bool _sttAvailable = false;
  bool _isListening = false;
  // null = pas encore tenté, true = correct, false = incorrect
  bool? _repeatResult;

  @override
  void initState() {
    super.initState();
    _initTts();
    _initStt();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('fr-FR');
      await _tts.setSpeechRate(0.5);
      await _tts.setVolume(1.0);
    } catch (_) {}
  }

  Future<void> _initStt() async {
    try {
      _sttAvailable = await _stt.initialize();
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  Future<void> _startRepeat(String expected) async {
    if (!_sttAvailable || _isListening) return;
    await _tts.stop();
    setState(() { _isListening = true; _repeatResult = null; });

    await _stt.listen(
      onResult: (result) {
        if (!result.finalResult) return;
        final heard = result.recognizedWords.toLowerCase().trim();
        final target = expected.toLowerCase().trim();
        final correct = heard.contains(target) || target.contains(heard) ||
            _similarity(heard, target) >= 0.6;
        if (mounted) setState(() { _repeatResult = correct; _isListening = false; });
      },
      localeId: 'fr_FR',
      listenFor: const Duration(seconds: 8),
      pauseFor: const Duration(seconds: 2),
    );
  }

  // Simple similarity : % of chars in common
  double _similarity(String a, String b) {
    if (a.isEmpty || b.isEmpty) return 0;
    final shorter = a.length < b.length ? a : b;
    final longer  = a.length < b.length ? b : a;
    int matches = 0;
    for (final c in shorter.split('')) {
      if (longer.contains(c)) matches++;
    }
    return matches / longer.length;
  }

  @override
  void dispose() {
    _tts.stop();
    _stt.stop();
    _pageController.dispose();
    super.dispose();
  }

  void _nextCard() {
    if (_currentPage < widget.lesson.words.length - 1) {
      setState(() { _showFrench = false; });
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      _finishLesson();
    }
  }

  void _prevCard() {
    if (_currentPage > 0) {
      setState(() { _showFrench = false; });
      _pageController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _finishLesson() {
    if (_completed) return;
    setState(() => _completed = true);
    context.read<AppProvider>().completeLesson(widget.lesson.id, widget.lesson.xpReward);
    _showCompletionDialog();
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 12),
            const Text('Leçon terminée !',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.xpColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star_rounded, color: AppTheme.xpColor),
                  const SizedBox(width: 6),
                  Text('+${widget.lesson.xpReward} XP gagnés !',
                      style: const TextStyle(color: AppTheme.xpColor, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Vous avez appris ${widget.lesson.words.length} mots en ${widget.lesson.title} !',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.textMedium)),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () { Navigator.pop(context); Navigator.pop(context); },
              child: const Text('Continuer'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final words = widget.lesson.words;
    final progress = (_currentPage + 1) / words.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        backgroundColor: AppTheme.primary,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
            minHeight: 6,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mot ${_currentPage + 1} sur ${words.length}',
                    style: const TextStyle(color: AppTheme.textLight, fontSize: 13)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(widget.lesson.category,
                      style: const TextStyle(color: AppTheme.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          // Card pager
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) => setState(() {
                _currentPage = i;
                _showFrench = false;
                _repeatResult = null;
              }),
              itemCount: words.length,
              itemBuilder: (context, i) => _WordCard(
                word: words[i],
                showFrench: _showFrench,
                onFlip: () => setState(() => _showFrench = !_showFrench),
                onSpeak: () => _speak(words[i].baoule),
                sttAvailable: _sttAvailable,
                isListening: _isListening,
                repeatResult: _repeatResult,
                onRepeat: () => _startRepeat(words[i].baoule),
              ),
            ),
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                if (_currentPage > 0)
                  OutlinedButton(
                    onPressed: _prevCard,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppTheme.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    ),
                    child: const Icon(Icons.arrow_back_rounded, color: AppTheme.primary),
                  ),
                if (_currentPage > 0) const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _nextCard,
                    icon: Icon(_currentPage == words.length - 1 ? Icons.done_all_rounded : Icons.arrow_forward_rounded),
                    label: Text(_currentPage == words.length - 1 ? 'Terminer' : 'Suivant'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WordCard extends StatelessWidget {
  final BaouleWord word;
  final bool showFrench;
  final VoidCallback onFlip;
  final VoidCallback onSpeak;
  final bool sttAvailable;
  final bool isListening;
  final bool? repeatResult;
  final VoidCallback onRepeat;

  const _WordCard({
    required this.word,
    required this.showFrench,
    required this.onFlip,
    required this.onSpeak,
    required this.sttAvailable,
    required this.isListening,
    required this.repeatResult,
    required this.onRepeat,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: onFlip,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: showFrench
                  ? [const Color(0xFF2D6A4F), const Color(0xFF52B788)]
                  : [AppTheme.primary, AppTheme.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: (showFrench ? const Color(0xFF2D6A4F) : AppTheme.primary).withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(showFrench ? '🇫🇷' : '🌍', style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 20),
                      Text(
                        showFrench ? word.french : word.baoule,
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      if (!showFrench) ...[
                        const SizedBox(height: 12),
                        Text('[${word.phonetic}]',
                            style: const TextStyle(color: Colors.white70, fontSize: 18, fontStyle: FontStyle.italic)),
                      ],
                      if (showFrench && word.exampleFrench != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(word.exampleFrench!,
                              style: const TextStyle(color: Colors.white, fontSize: 14),
                              textAlign: TextAlign.center),
                        ),
                      ],
                      const SizedBox(height: 16),
                      // Bouton répétition vocale (visible seulement côté Baoulé)
                      if (!showFrench && sttAvailable) ...[
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: isListening ? null : onRepeat,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: isListening
                                  ? AppTheme.error.withValues(alpha: 0.85)
                                  : repeatResult == true
                                      ? AppTheme.success.withValues(alpha: 0.85)
                                      : repeatResult == false
                                          ? AppTheme.error.withValues(alpha: 0.7)
                                          : Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isListening
                                      ? Icons.mic_rounded
                                      : repeatResult == true
                                          ? Icons.check_circle_rounded
                                          : repeatResult == false
                                              ? Icons.cancel_rounded
                                              : Icons.mic_none_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  isListening
                                      ? 'Je vous écoute...'
                                      : repeatResult == true
                                          ? 'Bravo ! Correct ✓'
                                          : repeatResult == false
                                              ? 'Réessayez'
                                              : 'Répéter ce mot',
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Text(
                        showFrench ? 'Appuyez pour voir en Baoulé' : 'Appuyez pour voir en français',
                        style: const TextStyle(color: Colors.white54, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: IconButton(
                  onPressed: onSpeak,
                  icon: const Icon(Icons.volume_up_rounded, color: Colors.white, size: 28),
                  tooltip: 'Écouter la prononciation',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
