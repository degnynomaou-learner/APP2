import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../data/baoule_data.dart';
import '../../providers/app_provider.dart';
import 'quiz_game_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  static const _categories = [
    ('Salutations', '👋', Color(0xFF3498DB)),
    ('Nombres', '🔢', Color(0xFF9B59B6)),
    ('Famille', '👨‍👩‍👧‍👦', Color(0xFFE74C3C)),
    ('Animaux', '🦁', Color(0xFF27AE60)),
    ('Couleurs', '🎨', Color(0xFFE67E22)),
    ('Nourriture', '🍽️', Color(0xFF1ABC9C)),
    ('Corps', '🧠', Color(0xFF34495E)),
    ('Verbes', '🏃', Color(0xFFD35400)),
  ];

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<AppProvider>().progress;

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
                    colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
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
                        const Text('Quiz Baoulé', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            _StatPill(Icons.quiz_rounded, '${progress.totalQuizzes} réponses'),
                            const SizedBox(width: 10),
                            _StatPill(Icons.percent_rounded, '${(progress.accuracy * 100).round()}% précision'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              title: const Text('Quiz'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Start all quiz button
                  _AllQuizButton(onTap: () => _startQuiz(context, null, 'Tous les thèmes')),
                  const SizedBox(height: 20),
                  const Text('Par thème', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final (name, emoji, color) = _categories[i];
                  final best = progress.quizBestScores[name] ?? 0;
                  return _CategoryCard(
                    name: name,
                    emoji: emoji,
                    color: color,
                    bestScore: best,
                    onTap: () => _startQuiz(context, name, name),
                  );
                },
                childCount: _categories.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _ScoreChart(scores: progress.quizBestScores),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }

  void _startQuiz(BuildContext context, String? category, String title) {
    final questions = category == null
        ? BaouleData.quizQuestions
        : BaouleData.quizQuestions.where((q) => q.category == category).toList();
    if (questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pas encore de questions pour ce thème.')),
      );
      return;
    }
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => QuizGameScreen(questions: questions, title: title),
    ));
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatPill(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AllQuizButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AllQuizButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primary, AppTheme.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: AppTheme.primary.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            const Text('⚡', style: TextStyle(fontSize: 40)),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quiz Rapide', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Testez toutes vos connaissances Baoulé !',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            const Icon(Icons.play_circle_filled_rounded, color: Colors.white, size: 40),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String name;
  final String emoji;
  final Color color;
  final int bestScore;
  final VoidCallback onTap;
  const _CategoryCard({required this.name, required this.emoji, required this.color, required this.bestScore, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
              child: Text(emoji, style: const TextStyle(fontSize: 26)),
            ),
            const Spacer(),
            Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textDark)),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.emoji_events_rounded, size: 14, color: AppTheme.xpColor),
                const SizedBox(width: 3),
                Text(bestScore > 0 ? 'Meilleur: $bestScore' : 'Pas encore joué',
                    style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreChart extends StatelessWidget {
  final Map<String, int> scores;
  const _ScoreChart({required this.scores});

  @override
  Widget build(BuildContext context) {
    if (scores.isEmpty) return const SizedBox.shrink();
    final entries = scores.entries.toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Mes meilleurs scores', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 12),
        Container(
          height: 180,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
          ),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 10,
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (val, _) {
                      final i = val.toInt();
                      if (i >= entries.length) return const SizedBox.shrink();
                      return Text(entries[i].key.substring(0, 3),
                          style: const TextStyle(fontSize: 10, color: AppTheme.textLight));
                    },
                  ),
                ),
              ),
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              barGroups: List.generate(entries.length, (i) => BarChartGroupData(
                x: i,
                barRods: [BarChartRodData(toY: entries[i].value.toDouble(), color: AppTheme.primary, width: 18, borderRadius: BorderRadius.circular(6))],
              )),
            ),
          ),
        ),
      ],
    );
  }
}
