import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../data/baoule_data.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';

class TranslationScreen extends StatefulWidget {
  const TranslationScreen({super.key});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final FlutterTts _tts = FlutterTts();
  bool _frenchToBaoule = true;
  String _result = '';
  List<BaouleWord> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _initTts();
    _ctrl.addListener(_onTextChange);
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('fr-FR');
      await _tts.setSpeechRate(0.45);
    } catch (_) {}
  }

  void _onTextChange() {
    if (_ctrl.text.isEmpty) {
      setState(() { _result = ''; _searchResults = []; });
      return;
    }
    // Live dictionary search
    final results = context.read<AppProvider>()
        .searchDictionary(_ctrl.text, frenchToBaoule: _frenchToBaoule);
    setState(() => _searchResults = results);
  }

  void _translate() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    final res = context.read<AppProvider>().translateText(text, _frenchToBaoule);
    setState(() => _result = res);
  }

  void _swap() {
    setState(() {
      _frenchToBaoule = !_frenchToBaoule;
      _result = '';
      _ctrl.clear();
      _searchResults = [];
    });
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  void _copyResult() {
    Clipboard.setData(ClipboardData(text: _result));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copié dans le presse-papier !'), duration: Duration(seconds: 2)),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text('Traduction Intelligente',
                            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(_frenchToBaoule ? 'Français → Baoulé' : 'Baoulé → Français',
                            style: const TextStyle(color: Colors.white60, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              ),
              title: const Text('Traduction'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Language toggle
                  _LanguageToggle(
                    frenchToBaoule: _frenchToBaoule,
                    onSwap: _swap,
                  ),
                  const SizedBox(height: 16),

                  // Input area
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A2E).withAlpha(10),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          child: Row(
                            children: [
                              Text(_frenchToBaoule ? '🇫🇷 Français' : '🌍 Baoulé',
                                  style: const TextStyle(color: AppTheme.textMedium, fontWeight: FontWeight.w600, fontSize: 13)),
                              const Spacer(),
                              if (_ctrl.text.isNotEmpty)
                                GestureDetector(
                                  onTap: () { _ctrl.clear(); setState(() { _result = ''; _searchResults = []; }); },
                                  child: const Icon(Icons.clear_rounded, size: 18, color: AppTheme.textLight),
                                ),
                            ],
                          ),
                        ),
                        TextField(
                          controller: _ctrl,
                          maxLines: 3,
                          minLines: 2,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            hintText: 'Entrez un mot ou une phrase...',
                            hintStyle: TextStyle(color: AppTheme.textLight),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(16),
                          ),
                          style: const TextStyle(fontSize: 18, color: AppTheme.textDark),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Translate button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _translate,
                      icon: const Icon(Icons.translate_rounded),
                      label: const Text('Traduire'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A2E),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Result
                  if (_result.isNotEmpty) _ResultCard(
                    result: _result,
                    targetLang: _frenchToBaoule ? 'Baoulé' : 'Français',
                    frenchToBaoule: _frenchToBaoule,
                    onSpeak: () => _speak(_result.split('\n').first),
                    onCopy: _copyResult,
                  ),

                  // Live search results
                  if (_searchResults.isNotEmpty && _result.isEmpty) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text('Suggestions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                        const Spacer(),
                        Text('${_searchResults.length} résultats', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ..._searchResults.take(5).map((w) => _WordResultTile(
                      word: w,
                      frenchToBaoule: _frenchToBaoule,
                      onSpeak: () => _speak(w.baoule),
                      onTap: () {
                        _ctrl.text = _frenchToBaoule ? w.french : w.baoule;
                        _translate();
                      },
                    )),
                  ],

                  const SizedBox(height: 20),
                  // Dictionary section
                  _DictionarySection(frenchToBaoule: _frenchToBaoule, onSpeak: _speak),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final bool frenchToBaoule;
  final VoidCallback onSwap;
  const _LanguageToggle({required this.frenchToBaoule, required this.onSwap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: frenchToBaoule ? const Color(0xFF1A1A2E) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('🇫🇷 Français',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: frenchToBaoule ? Colors.white : AppTheme.textLight,
                    fontWeight: FontWeight.w600,
                  )),
            ),
          ),
          GestureDetector(
            onTap: onSwap,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primary.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.swap_horiz_rounded, color: AppTheme.primary, size: 22),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: !frenchToBaoule ? const Color(0xFF1A1A2E) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('🌍 Baoulé',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: !frenchToBaoule ? Colors.white : AppTheme.textLight,
                    fontWeight: FontWeight.w600,
                  )),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final String result, targetLang;
  final bool frenchToBaoule;
  final VoidCallback onSpeak, onCopy;
  const _ResultCard({required this.result, required this.targetLang, required this.frenchToBaoule, required this.onSpeak, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF1A1A2E).withAlpha(60), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(frenchToBaoule ? '🌍 Baoulé' : '🇫🇷 Français',
                  style: const TextStyle(color: Colors.white60, fontSize: 13, fontWeight: FontWeight.w600)),
              const Spacer(),
              GestureDetector(
                onTap: onCopy,
                child: const Icon(Icons.copy_rounded, color: Colors.white54, size: 18),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onSpeak,
                child: const Icon(Icons.volume_up_rounded, color: Colors.white, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(result,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600, height: 1.5)),
        ],
      ),
    );
  }
}

class _WordResultTile extends StatelessWidget {
  final BaouleWord word;
  final bool frenchToBaoule;
  final VoidCallback onSpeak, onTap;
  const _WordResultTile({required this.word, required this.frenchToBaoule, required this.onSpeak, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 4)],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(frenchToBaoule ? word.french : word.baoule,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                  const SizedBox(height: 2),
                  Text(frenchToBaoule ? '→ ${word.baoule}  [${word.phonetic}]' : '→ ${word.french}',
                      style: const TextStyle(color: AppTheme.primary, fontSize: 13)),
                ],
              ),
            ),
            GestureDetector(
              onTap: onSpeak,
              child: const Icon(Icons.volume_up_rounded, color: AppTheme.textLight, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

class _DictionarySection extends StatefulWidget {
  final bool frenchToBaoule;
  final Future<void> Function(String) onSpeak;
  const _DictionarySection({required this.frenchToBaoule, required this.onSpeak});

  @override
  State<_DictionarySection> createState() => _DictionarySectionState();
}

class _DictionarySectionState extends State<_DictionarySection> {
  String _selectedCategory = 'Tous';
  static const _categories = ['Tous', 'Salutations', 'Nombres', 'Couleurs', 'Famille', 'Animaux', 'Nourriture', 'Corps', 'Verbes', 'Nature'];

  @override
  Widget build(BuildContext context) {
    final words = _selectedCategory == 'Tous'
        ? BaouleData.dictionary
        : BaouleData.dictionary.where((w) => w.category == _selectedCategory).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Dictionnaire Baoulé', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 10),
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = _categories[i];
              final selected = cat == _selectedCategory;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFF1A1A2E) : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: selected ? const Color(0xFF1A1A2E) : Colors.grey.shade300),
                  ),
                  child: Text(cat,
                      style: TextStyle(
                        color: selected ? Colors.white : AppTheme.textMedium,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                        fontSize: 12,
                      )),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        ...words.map((w) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 4)],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(w.baoule,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textDark)),
                    Text('[${w.phonetic}]',
                        style: const TextStyle(color: AppTheme.textLight, fontSize: 12, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 2),
                    Text(w.french, style: const TextStyle(color: AppTheme.primary, fontSize: 14)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => widget.onSpeak(w.baoule),
                icon: const Icon(Icons.volume_up_rounded, color: AppTheme.textLight, size: 20),
              ),
            ],
          ),
        )),
      ],
    );
  }
}
