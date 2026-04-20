class BaouleWord {
  final String id;
  final String baoule;
  final String french;
  final String phonetic;
  final String category;
  final String? exampleBaoule;
  final String? exampleFrench;

  const BaouleWord({
    required this.id,
    required this.baoule,
    required this.french,
    required this.phonetic,
    required this.category,
    this.exampleBaoule,
    this.exampleFrench,
  });
}

class LessonModule {
  final String id;
  final String title;
  final String description;
  final String category;
  final String emoji;
  final List<BaouleWord> words;
  final int xpReward;
  final String difficulty;

  const LessonModule({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.emoji,
    required this.words,
    required this.xpReward,
    required this.difficulty,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String category;
  final String type; // 'baoule_to_french', 'french_to_baoule', 'audio'

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.category,
    required this.type,
  });
}

class ChatMessage {
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final String? baouleWord;

  ChatMessage({
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.baouleWord,
  });
}

class UserProgress {
  int xp;
  int level;
  int streak;
  List<String> completedLessons;
  Map<String, int> quizBestScores;
  Map<String, int> gameHighScores;
  DateTime? lastLoginDate;
  int totalQuizzes;
  int correctAnswers;

  UserProgress({
    required this.xp,
    required this.level,
    required this.streak,
    required this.completedLessons,
    required this.quizBestScores,
    required this.gameHighScores,
    this.lastLoginDate,
    required this.totalQuizzes,
    required this.correctAnswers,
  });

  factory UserProgress.initial() => UserProgress(
        xp: 0,
        level: 1,
        streak: 0,
        completedLessons: [],
        quizBestScores: {},
        gameHighScores: {},
        totalQuizzes: 0,
        correctAnswers: 0,
      );

  int get xpForNextLevel => level * 100;
  int get xpInCurrentLevel => xp - ((level - 1) * (level) ~/ 2) * 100;
  double get levelProgress {
    if (xpForNextLevel == 0) return 1.0;
    return (xpInCurrentLevel / xpForNextLevel).clamp(0.0, 1.0);
  }

  double get accuracy =>
      totalQuizzes == 0 ? 0 : correctAnswers / totalQuizzes;

  Map<String, dynamic> toJson() => {
        'xp': xp,
        'level': level,
        'streak': streak,
        'completedLessons': completedLessons,
        'quizBestScores': quizBestScores,
        'gameHighScores': gameHighScores,
        'lastLoginDate': lastLoginDate?.toIso8601String(),
        'totalQuizzes': totalQuizzes,
        'correctAnswers': correctAnswers,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
        xp: json['xp'] ?? 0,
        level: json['level'] ?? 1,
        streak: json['streak'] ?? 0,
        completedLessons: List<String>.from(json['completedLessons'] ?? []),
        quizBestScores: Map<String, int>.from(json['quizBestScores'] ?? {}),
        gameHighScores: Map<String, int>.from(json['gameHighScores'] ?? {}),
        lastLoginDate: json['lastLoginDate'] != null
            ? DateTime.parse(json['lastLoginDate'])
            : null,
        totalQuizzes: json['totalQuizzes'] ?? 0,
        correctAnswers: json['correctAnswers'] ?? 0,
      );
}

class WordMatchCard {
  final String id;
  final String text;
  final bool isBaoule;
  bool isFlipped;
  bool isMatched;

  WordMatchCard({
    required this.id,
    required this.text,
    required this.isBaoule,
    this.isFlipped = false,
    this.isMatched = false,
  });
}

class WordSearchCell {
  String letter;
  bool isSelected;
  bool isFound;
  int? wordIndex;

  WordSearchCell({
    required this.letter,
    this.isSelected = false,
    this.isFound = false,
    this.wordIndex,
  });
}
