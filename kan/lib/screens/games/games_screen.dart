import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../providers/app_provider.dart';
import 'word_match_screen.dart';
import 'word_search_screen.dart';
import 'scrabble_screen.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scores = context.watch<AppProvider>().progress.gameHighScores;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1ABC9C), Color(0xFF148F77)],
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
                        const Text('Jeux Baoulé', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        const Text('Apprenez en vous amusant !',
                            style: TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              ),
              title: const Text('Jeux'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _GameCard(
                  title: 'Correspondance de Mots',
                  subtitle: 'Associez les mots Baoulé à leur traduction française',
                  emoji: '🃏',
                  color: const Color(0xFF3498DB),
                  bestScore: scores['word_match'] ?? 0,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WordMatchScreen())),
                ),
                const SizedBox(height: 14),
                _GameCard(
                  title: 'Mots Mêlés',
                  subtitle: 'Retrouvez les mots Baoulé cachés dans la grille',
                  emoji: '🔍',
                  color: const Color(0xFF9B59B6),
                  bestScore: scores['word_search'] ?? 0,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WordSearchScreen())),
                ),
                const SizedBox(height: 14),
                _GameCard(
                  title: 'Scrabble Baoulé',
                  subtitle: 'Reconstituez les mots à partir de lettres mélangées',
                  emoji: '🔤',
                  color: const Color(0xFFE74C3C),
                  bestScore: scores['scrabble'] ?? 0,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScrabbleScreen())),
                ),
                const SizedBox(height: 20),
                _TipsCard(),
              ]),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final String title, subtitle, emoji;
  final Color color;
  final int bestScore;
  final VoidCallback onTap;

  const _GameCard({
    required this.title, required this.subtitle, required this.emoji,
    required this.color, required this.bestScore, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withAlpha(40), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withAlpha(200)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 60))),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                        const SizedBox(height: 4),
                        Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                        const SizedBox(height: 8),
                        if (bestScore > 0)
                          Row(
                            children: [
                              const Icon(Icons.emoji_events_rounded, color: AppTheme.xpColor, size: 16),
                              const SizedBox(width: 4),
                              Text('Meilleur : $bestScore pts',
                                  style: const TextStyle(color: AppTheme.xpColor, fontSize: 12, fontWeight: FontWeight.w600)),
                            ],
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: color.withAlpha(25), shape: BoxShape.circle),
                    child: Icon(Icons.play_arrow_rounded, color: color, size: 28),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TipsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accent.withAlpha(40),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent, width: 1.5),
      ),
      child: const Row(
        children: [
          Text('💡', style: TextStyle(fontSize: 24)),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Conseil', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                SizedBox(height: 4),
                Text('Jouez aux jeux après chaque leçon pour mémoriser les mots plus facilement !',
                    style: TextStyle(color: AppTheme.textMedium, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
