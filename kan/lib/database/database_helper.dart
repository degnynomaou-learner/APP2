import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _db;

  static Future<void> initFfi() async {
    try {
      if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
        sqfliteFfiInit();
        databaseFactory = databaseFactoryFfi;
      }
    } catch (_) {}
  }

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'kan.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await _createTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Drop everything and recreate (dev app, no production data to preserve)
    await db.execute('DROP TABLE IF EXISTS settings');
    await db.execute('DROP TABLE IF EXISTS chat_messages');
    await db.execute('DROP TABLE IF EXISTS user_progress');
    await db.execute('DROP TABLE IF EXISTS users');
    await _createTables(db);
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE NOT NULL,
        email TEXT,
        password_hash TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS user_progress (
        user_id INTEGER PRIMARY KEY,
        xp INTEGER DEFAULT 0,
        level INTEGER DEFAULT 1,
        streak INTEGER DEFAULT 1,
        total_quizzes INTEGER DEFAULT 0,
        correct_answers INTEGER DEFAULT 0,
        last_login TEXT,
        completed_lessons TEXT DEFAULT '[]',
        quiz_best_scores TEXT DEFAULT '{}',
        game_high_scores TEXT DEFAULT '{}'
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS chat_messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        content TEXT NOT NULL,
        is_user INTEGER NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS settings (
        user_id INTEGER NOT NULL,
        key TEXT NOT NULL,
        value TEXT NOT NULL,
        PRIMARY KEY (user_id, key)
      )
    ''');
  }

  // ── Users ─────────────────────────────────────────────────────────────────

  Future<int> createUser(String username, String email, String passwordHash) async {
    final database = await db;
    final now = DateTime.now().toIso8601String();
    final id = await database.insert('users', {
      'username': username,
      'email': email,
      'password_hash': passwordHash,
      'created_at': now,
    });
    // Create default progress row for this user
    await database.insert('user_progress', {'user_id': id});
    return id;
  }

  Future<Map<String, dynamic>?> getUserByUsername(String username) async {
    final database = await db;
    final rows = await database.query('users', where: 'username = ?', whereArgs: [username]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final database = await db;
    final rows = await database.query('users', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> updateUser(int userId, {String? username, String? email, String? passwordHash}) async {
    final database = await db;
    final data = <String, dynamic>{};
    if (username != null) data['username'] = username;
    if (email != null) data['email'] = email;
    if (passwordHash != null) data['password_hash'] = passwordHash;
    if (data.isEmpty) return;
    await database.update('users', data, where: 'id = ?', whereArgs: [userId]);
  }

  Future<void> deleteUser(int userId) async {
    final database = await db;
    await database.delete('chat_messages', where: 'user_id = ?', whereArgs: [userId]);
    await database.delete('user_progress', where: 'user_id = ?', whereArgs: [userId]);
    await database.delete('settings', where: 'user_id = ?', whereArgs: [userId]);
    await database.delete('users', where: 'id = ?', whereArgs: [userId]);
  }

  // ── Progress ──────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>?> loadProgress(int userId) async {
    final database = await db;
    final rows = await database.query('user_progress', where: 'user_id = ?', whereArgs: [userId]);
    if (rows.isEmpty) {
      await database.insert('user_progress', {'user_id': userId});
      return (await database.query('user_progress', where: 'user_id = ?', whereArgs: [userId])).first;
    }
    return rows.first;
  }

  Future<void> saveProgress(int userId, Map<String, dynamic> data) async {
    final database = await db;
    await database.update('user_progress', data, where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<void> resetProgress(int userId) async {
    final database = await db;
    await database.update('user_progress', {
      'xp': 0,
      'level': 1,
      'streak': 1,
      'total_quizzes': 0,
      'correct_answers': 0,
      'last_login': null,
      'completed_lessons': '[]',
      'quiz_best_scores': '{}',
      'game_high_scores': '{}',
    }, where: 'user_id = ?', whereArgs: [userId]);
  }

  // ── Chat Messages ─────────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> loadMessages(int userId, {int limit = 50}) async {
    final database = await db;
    return database.query(
      'chat_messages',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'timestamp ASC',
      limit: limit,
    );
  }

  Future<void> saveMessage(int userId, String content, bool isUser) async {
    final database = await db;
    await database.insert('chat_messages', {
      'user_id': userId,
      'content': content,
      'is_user': isUser ? 1 : 0,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  Future<void> clearMessages(int userId) async {
    final database = await db;
    await database.delete('chat_messages', where: 'user_id = ?', whereArgs: [userId]);
  }

  // ── Settings ──────────────────────────────────────────────────────────────

  Future<String?> getSetting(int userId, String key) async {
    final database = await db;
    final rows = await database.query(
      'settings',
      where: 'user_id = ? AND key = ?',
      whereArgs: [userId, key],
    );
    return rows.isEmpty ? null : rows.first['value'] as String?;
  }

  Future<void> setSetting(int userId, String key, String value) async {
    final database = await db;
    await database.insert(
      'settings',
      {'user_id': userId, 'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
