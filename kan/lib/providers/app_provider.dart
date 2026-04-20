import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../models/user_model.dart';
import '../data/baoule_data.dart';
import '../database/database_helper.dart';
import '../services/auth_service.dart';
import '../services/claude_service.dart';

class AppProvider extends ChangeNotifier {
  AppUser? _currentUser;
  UserProgress _progress = UserProgress.initial();
  List<ChatMessage> _messages = [];
  bool _isTyping = false;
  String _apiKey = '';

  final List<Map<String, String>> _history = [];
  final _db = DatabaseHelper();
  final _auth = AuthService();

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  UserProgress get progress => _progress;
  List<ChatMessage> get messages => _messages;
  bool get isTyping => _isTyping;
  String get apiKey => _apiKey;

  // ── Auth ──────────────────────────────────────────────────────────────────

  Future<void> tryRestoreSession() async {
    final user = await _auth.restoreSession();
    if (user != null) {
      await _loadUserData(user);
    }
  }

  Future<void> login(String username, String password) async {
    final user = await _auth.login(username, password);
    await _auth.saveSession(user.id);
    await _loadUserData(user);
  }

  Future<void> register(String username, String email, String password) async {
    final user = await _auth.register(username, email, password);
    await _auth.saveSession(user.id);
    await _loadUserData(user);
  }

  Future<void> logout() async {
    await _auth.clearSession();
    _currentUser = null;
    _progress = UserProgress.initial();
    _messages = [];
    _history.clear();
    _apiKey = '';
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    final user = _currentUser;
    if (user == null) return;
    await _auth.deleteAccount(user.id, user.username);
    _currentUser = null;
    _progress = UserProgress.initial();
    _messages = [];
    _history.clear();
    _apiKey = '';
    notifyListeners();
  }

  Future<void> updateProfile({
    String? newUsername,
    String? newEmail,
    String? currentPassword,
    String? newPassword,
  }) async {
    final user = _currentUser;
    if (user == null) return;
    final updated = await _auth.updateProfile(
      userId: user.id,
      currentUsername: user.username,
      newUsername: newUsername?.trim().isEmpty == true ? null : newUsername?.trim(),
      newEmail: newEmail?.trim(),
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    _currentUser = updated;
    notifyListeners();
  }

  Future<void> _loadUserData(AppUser user) async {
    _currentUser = user;
    _progress = UserProgress.initial();
    _messages = [];
    _history.clear();
    await _loadProgress();
    await _loadApiKey();
    await _loadChatHistory();
    _checkStreak();
    notifyListeners();
  }

  // ── Progress ─────────────────────────────────────────────────────────────

  Future<void> _loadProgress() async {
    final userId = _currentUser?.id;
    if (userId == null) return;
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        final json = prefs.getString('web_progress_$userId');
        if (json != null) {
          _progress = UserProgress.fromJson(jsonDecode(json));
        }
      } else {
        final row = await _db.loadProgress(userId);
        if (row != null) {
          _progress = UserProgress(
            xp: row['xp'] as int,
            level: row['level'] as int,
            streak: row['streak'] as int,
            totalQuizzes: row['total_quizzes'] as int,
            correctAnswers: row['correct_answers'] as int,
            lastLoginDate: row['last_login'] != null
                ? DateTime.tryParse(row['last_login'] as String)
                : null,
            completedLessons: List<String>.from(
                jsonDecode(row['completed_lessons'] as String? ?? '[]')),
            quizBestScores: Map<String, int>.from(
                jsonDecode(row['quiz_best_scores'] as String? ?? '{}')),
            gameHighScores: Map<String, int>.from(
                jsonDecode(row['game_high_scores'] as String? ?? '{}')),
          );
        }
      }
    } catch (_) {}
  }

  Future<void> _saveProgress() async {
    final userId = _currentUser?.id;
    if (userId == null) return;
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('web_progress_$userId', jsonEncode(_progress.toJson()));
      } else {
        await _db.saveProgress(userId, {
          'xp': _progress.xp,
          'level': _progress.level,
          'streak': _progress.streak,
          'total_quizzes': _progress.totalQuizzes,
          'correct_answers': _progress.correctAnswers,
          'last_login': _progress.lastLoginDate?.toIso8601String(),
          'completed_lessons': jsonEncode(_progress.completedLessons),
          'quiz_best_scores': jsonEncode(_progress.quizBestScores),
          'game_high_scores': jsonEncode(_progress.gameHighScores),
        });
      }
    } catch (_) {}
  }

  void _checkStreak() {
    final now = DateTime.now();
    final last = _progress.lastLoginDate;
    if (last == null) {
      _progress.streak = 1;
    } else {
      final diff = now.difference(last).inDays;
      if (diff == 1) { _progress.streak++; }
      else if (diff > 1) { _progress.streak = 1; }
    }
    _progress.lastLoginDate = now;
    _saveProgress();
  }

  void addXp(int amount) {
    _progress.xp += amount;
    while (_progress.xp >= _progress.level * 100) {
      _progress.xp -= _progress.level * 100;
      _progress.level++;
    }
    _saveProgress();
    notifyListeners();
  }

  void completeLesson(String lessonId, int xp) {
    if (!_progress.completedLessons.contains(lessonId)) {
      _progress.completedLessons.add(lessonId);
    }
    addXp(xp);
  }

  void recordQuizResult(String category, int score, int total) {
    _progress.totalQuizzes += total;
    _progress.correctAnswers += score;
    final current = _progress.quizBestScores[category] ?? 0;
    if (score > current) _progress.quizBestScores[category] = score;
    addXp(score * 10);
    _saveProgress();
    notifyListeners();
  }

  void recordGameScore(String game, int score) {
    final current = _progress.gameHighScores[game] ?? 0;
    if (score > current) _progress.gameHighScores[game] = score;
    addXp(score);
    _saveProgress();
    notifyListeners();
  }

  Future<void> resetProgress() async {
    final userId = _currentUser?.id;
    if (userId == null) return;
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('web_progress_$userId');
      } else {
        await _db.resetProgress(userId);
      }
    } catch (_) {}
    _progress = UserProgress.initial();
    _messages = [];
    _history.clear();
    _addWelcomeMessage();
    notifyListeners();
  }

  // ── API Key ───────────────────────────────────────────────────────────────

  Future<void> _loadApiKey() async {
    final userId = _currentUser?.id;
    if (userId == null) return;
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        _apiKey = prefs.getString('web_apikey_$userId') ?? '';
      } else {
        _apiKey = await _db.getSetting(userId, 'claude_api_key') ?? '';
      }
    } catch (_) {}
  }

  Future<void> setApiKey(String key) async {
    final userId = _currentUser?.id;
    if (userId == null) return;
    _apiKey = key;
    try {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('web_apikey_$userId', key);
      } else {
        await _db.setSetting(userId, 'claude_api_key', key);
      }
    } catch (_) {}
    notifyListeners();
  }

  // ── Chat ──────────────────────────────────────────────────────────────────

  Future<void> _loadChatHistory() async {
    final userId = _currentUser?.id;
    if (userId == null) { _addWelcomeMessage(); return; }
    try {
      if (kIsWeb) {
        _addWelcomeMessage();
        return;
      }
      final rows = await _db.loadMessages(userId);
      if (rows.isEmpty) {
        _addWelcomeMessage();
      } else {
        _messages = rows.map((r) => ChatMessage(
          content: r['content'] as String,
          isUser: (r['is_user'] as int) == 1,
          timestamp: DateTime.parse(r['timestamp'] as String),
        )).toList();
        final recentUser = _messages.where((m) => m.isUser).toList();
        final recentBot = _messages.where((m) => !m.isUser).toList();
        final limit = recentUser.length < 5 ? recentUser.length : 5;
        for (int i = recentUser.length - limit; i < recentUser.length; i++) {
          _history.add({'role': 'user', 'content': recentUser[i].content});
          if (i < recentBot.length) {
            _history.add({'role': 'assistant', 'content': recentBot[i].content});
          }
        }
      }
      notifyListeners();
    } catch (_) {
      _addWelcomeMessage();
    }
  }

  void _addWelcomeMessage() {
    final name = _currentUser?.username ?? '';
    final msg = ChatMessage(
      content: 'Mô${name.isNotEmpty ? ", $name" : ""} ! 👋 Je suis KAN, votre assistant pour apprendre le Baoulé.\n\nPosez-moi des questions, demandez des traductions, ou tapez "aide" pour commencer !',
      isUser: false,
      timestamp: DateTime.now(),
    );
    _messages.add(msg);
    final userId = _currentUser?.id;
    if (!kIsWeb && userId != null) {
      _db.saveMessage(userId, msg.content, false);
    }
  }

  Future<void> clearChatHistory() async {
    final userId = _currentUser?.id;
    if (!kIsWeb && userId != null) {
      try { await _db.clearMessages(userId); } catch (_) {}
    }
    _messages.clear();
    _history.clear();
    _addWelcomeMessage();
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    final userId = _currentUser?.id;
    final userMsg = ChatMessage(content: text, isUser: true, timestamp: DateTime.now());
    _messages.add(userMsg);
    if (!kIsWeb && userId != null) {
      try { await _db.saveMessage(userId, text, true); } catch (_) {}
    }
    notifyListeners();

    _isTyping = true;
    notifyListeners();

    try {
      String response;
      if (_apiKey.isNotEmpty) {
        final service = ClaudeService(_apiKey);
        response = await service.sendMessage(_history, text);
        _history.add({'role': 'user', 'content': text});
        _history.add({'role': 'assistant', 'content': response});
        if (_history.length > 20) _history.removeRange(0, _history.length - 20);
      } else {
        await Future.delayed(const Duration(milliseconds: 800));
        response = BaouleData.getChatbotResponse(text);
      }
      final botMsg = ChatMessage(content: response, isUser: false, timestamp: DateTime.now());
      _messages.add(botMsg);
      if (!kIsWeb && userId != null) {
        try { await _db.saveMessage(userId, response, false); } catch (_) {}
      }
    } catch (e) {
      final errMsg = ChatMessage(
        content: '⚠️ ${e.toString().replaceAll('Exception: ', '')}',
        isUser: false,
        timestamp: DateTime.now(),
      );
      _messages.add(errMsg);
      if (!kIsWeb && userId != null) {
        try { await _db.saveMessage(userId, errMsg.content, false); } catch (_) {}
      }
    }

    _isTyping = false;
    notifyListeners();
  }

  // ── Translation ───────────────────────────────────────────────────────────

  String translateText(String text, bool frenchToBaoule) {
    final lower = text.toLowerCase().trim();
    if (frenchToBaoule) {
      for (final word in BaouleData.dictionary) {
        if (word.french.toLowerCase() == lower ||
            word.french.toLowerCase().contains(lower)) {
          return '${word.baoule}\n[${word.phonetic}]'
              '${word.exampleBaoule != null ? '\n\nEx: ${word.exampleBaoule}\n→ ${word.exampleFrench}' : ''}';
        }
      }
    } else {
      for (final word in BaouleData.dictionary) {
        if (word.baoule.toLowerCase() == lower ||
            word.baoule.toLowerCase().contains(lower)) {
          return '${word.french}'
              '${word.exampleFrench != null ? '\n\nEx: ${word.exampleBaoule}\n→ ${word.exampleFrench}' : ''}';
        }
      }
    }
    return frenchToBaoule
        ? 'Mot non trouvé dans le dictionnaire.\nEssayez un mot plus simple.'
        : 'Mot Baoulé non trouvé.\nEssayez un autre mot.';
  }

  List<BaouleWord> searchDictionary(String query, {bool frenchToBaoule = true}) {
    if (query.isEmpty) return [];
    final lower = query.toLowerCase();
    return BaouleData.dictionary.where((w) {
      return frenchToBaoule
          ? w.french.toLowerCase().contains(lower)
          : w.baoule.toLowerCase().contains(lower);
    }).toList();
  }
}
