import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_theme.dart';
import '../providers/app_provider.dart';
import 'learning/learning_screen.dart';
import 'quiz/quiz_screen.dart';
import 'games/games_screen.dart';
import 'chatbot/chatbot_screen.dart';
import 'translation/translation_screen.dart';
import 'profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    LearningScreen(),
    QuizScreen(),
    GamesScreen(),
    ChatbotScreen(),
    TranslationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<AppProvider>().progress;

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          selectedItemColor: AppTheme.primary,
          unselectedItemColor: AppTheme.textLight,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 11,
          unselectedFontSize: 10,
          items: [
            _navItem(Icons.school_rounded, Icons.school_outlined, 'Apprendre'),
            _navItem(Icons.quiz_rounded, Icons.quiz_outlined, 'Quiz'),
            _navItem(Icons.sports_esports_rounded, Icons.sports_esports_outlined, 'Jeux'),
            _navItem(Icons.chat_bubble_rounded, Icons.chat_bubble_outline_rounded, 'Chatbot'),
            _navItem(Icons.translate_rounded, Icons.translate_rounded, 'Traduction'),
            _navItem(Icons.person_rounded, Icons.person_outline_rounded, 'Profil'),
          ],
        ),
      ),
      floatingActionButton: _currentIndex == 0
          ? _XpBadge(xp: progress.xp, level: progress.level)
          : null,
    );
  }

  BottomNavigationBarItem _navItem(IconData active, IconData inactive, String label) {
    return BottomNavigationBarItem(
      icon: Icon(inactive),
      activeIcon: Icon(active),
      label: label,
    );
  }
}

class _XpBadge extends StatelessWidget {
  final int xp;
  final int level;
  const _XpBadge({required this.xp, required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.xpColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Colors.white, size: 18),
          const SizedBox(width: 4),
          Text('Niv. $level · $xp XP',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}
