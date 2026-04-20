import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../database/database_helper.dart';

/// Clé SharedPreferences pour stocker l'ID de la session courante.
const _kSessionKey = 'kan_current_user_id';

/// Web : stockage de tous les utilisateurs en JSON dans SharedPreferences.
const _kWebUsersKey = 'kan_web_users';
const _kWebNextIdKey = 'kan_web_next_id';

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);
  @override
  String toString() => message;
}

class AuthService {
  final _db = DatabaseHelper();

  // ── Hash ──────────────────────────────────────────────────────────────────

  String _hash(String password, String username) {
    final bytes = utf8.encode('kan_baoule_${username.toLowerCase()}_$password');
    return sha256.convert(bytes).toString();
  }

  // ── Register ──────────────────────────────────────────────────────────────

  Future<AppUser> register(String username, String email, String password) async {
    if (username.trim().length < 3) {
      throw const AuthException("Le nom d'utilisateur doit faire au moins 3 caractères.");
    }
    if (password.length < 6) {
      throw const AuthException('Le mot de passe doit faire au moins 6 caractères.');
    }

    final hash = _hash(password, username.trim());

    if (kIsWeb) {
      return _webRegister(username.trim(), email.trim(), hash);
    } else {
      return _dbRegister(username.trim(), email.trim(), hash);
    }
  }

  Future<AppUser> _dbRegister(String username, String email, String hash) async {
    final existing = await _db.getUserByUsername(username);
    if (existing != null) {
      throw const AuthException("Ce nom d'utilisateur est déjà pris.");
    }
    final id = await _db.createUser(username, email, hash);
    return AppUser(
      id: id,
      username: username,
      email: email,
      createdAt: DateTime.now(),
    );
  }

  Future<AppUser> _webRegister(String username, String email, String hash) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _webLoadUsers(prefs);
    if (users.containsKey(username)) {
      throw const AuthException("Ce nom d'utilisateur est déjà pris.");
    }
    final nextId = (prefs.getInt(_kWebNextIdKey) ?? 0) + 1;
    await prefs.setInt(_kWebNextIdKey, nextId);

    final user = AppUser(id: nextId, username: username, email: email, createdAt: DateTime.now());
    users[username] = {
      ...user.toMap(),
      'password_hash': hash,
    };
    await prefs.setString(_kWebUsersKey, jsonEncode(users));
    return user;
  }

  // ── Login ─────────────────────────────────────────────────────────────────

  Future<AppUser> login(String username, String password) async {
    if (username.trim().isEmpty || password.isEmpty) {
      throw const AuthException('Veuillez remplir tous les champs.');
    }

    final hash = _hash(password, username.trim());

    if (kIsWeb) {
      return _webLogin(username.trim(), hash);
    } else {
      return _dbLogin(username.trim(), hash);
    }
  }

  Future<AppUser> _dbLogin(String username, String hash) async {
    final row = await _db.getUserByUsername(username);
    if (row == null) {
      throw const AuthException("Nom d'utilisateur introuvable.");
    }
    if (row['password_hash'] != hash) {
      throw const AuthException('Mot de passe incorrect.');
    }
    return AppUser.fromMap(row);
  }

  Future<AppUser> _webLogin(String username, String hash) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _webLoadUsers(prefs);
    final data = users[username];
    if (data == null) {
      throw const AuthException("Nom d'utilisateur introuvable.");
    }
    if (data['password_hash'] != hash) {
      throw const AuthException('Mot de passe incorrect.');
    }
    return AppUser.fromMap(Map<String, dynamic>.from(data as Map));
  }

  // ── Session ───────────────────────────────────────────────────────────────

  Future<void> saveSession(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kSessionKey, userId);
  }

  Future<AppUser?> restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt(_kSessionKey);
      if (userId == null) return null;

      if (kIsWeb) {
        final users = _webLoadUsers(prefs);
        for (final data in users.values) {
          final m = Map<String, dynamic>.from(data as Map);
          if (m['id'] == userId) return AppUser.fromMap(m);
        }
        return null;
      } else {
        final row = await _db.getUserById(userId);
        return row != null ? AppUser.fromMap(row) : null;
      }
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSessionKey);
  }

  // ── Delete account ────────────────────────────────────────────────────────

  Future<void> deleteAccount(int userId, String username) async {
    await clearSession();
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      final users = _webLoadUsers(prefs);
      users.remove(username);
      await prefs.setString(_kWebUsersKey, jsonEncode(users));
      await prefs.remove('web_progress_$userId');
      await prefs.remove('web_apikey_$userId');
    } else {
      await _db.deleteUser(userId);
    }
  }

  // ── Update profile ────────────────────────────────────────────────────────

  Future<AppUser> updateProfile({
    required int userId,
    required String currentUsername,
    String? newUsername,
    String? newEmail,
    String? currentPassword,
    String? newPassword,
  }) async {
    final needsPasswordCheck = newUsername != null || newPassword != null;

    if (needsPasswordCheck) {
      if (currentPassword == null || currentPassword.isEmpty) {
        throw const AuthException('Mot de passe actuel requis pour modifier le nom ou le mot de passe.');
      }
      final hash = _hash(currentPassword, currentUsername);
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        final users = _webLoadUsers(prefs);
        final data = users[currentUsername];
        if (data == null || data['password_hash'] != hash) {
          throw const AuthException('Mot de passe actuel incorrect.');
        }
      } else {
        final row = await _db.getUserById(userId);
        if (row == null || row['password_hash'] != hash) {
          throw const AuthException('Mot de passe actuel incorrect.');
        }
      }
    }

    final effectiveUsername = newUsername ?? currentUsername;
    if (newUsername != null && newUsername != currentUsername) {
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        final users = _webLoadUsers(prefs);
        if (users.containsKey(newUsername)) {
          throw const AuthException("Ce nom d'utilisateur est déjà pris.");
        }
      } else {
        final existing = await _db.getUserByUsername(newUsername);
        if (existing != null) throw const AuthException("Ce nom d'utilisateur est déjà pris.");
      }
    }

    // Recalculate hash when username changes (salt changes) or new password set
    String? newHash;
    if (newPassword != null) {
      newHash = _hash(newPassword, effectiveUsername);
    } else if (newUsername != null && newUsername != currentUsername && currentPassword != null) {
      newHash = _hash(currentPassword, effectiveUsername);
    }

    if (kIsWeb) {
      return _webUpdateProfile(
        userId: userId,
        currentUsername: currentUsername,
        newUsername: newUsername,
        newEmail: newEmail,
        newHash: newHash,
      );
    } else {
      await _db.updateUser(userId,
          username: newUsername, email: newEmail, passwordHash: newHash);
      final row = await _db.getUserById(userId);
      return AppUser.fromMap(row!);
    }
  }

  Future<AppUser> _webUpdateProfile({
    required int userId,
    required String currentUsername,
    String? newUsername,
    String? newEmail,
    String? newHash,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _webLoadUsers(prefs);
    final data = Map<String, dynamic>.from(users[currentUsername] as Map);

    if (newUsername != null && newUsername != currentUsername) {
      users.remove(currentUsername);
      data['username'] = newUsername;
    }
    if (newEmail != null) data['email'] = newEmail;
    if (newHash != null) data['password_hash'] = newHash;
    users[newUsername ?? currentUsername] = data;

    await prefs.setString(_kWebUsersKey, jsonEncode(users));
    return AppUser.fromMap(Map<String, dynamic>.from(data));
  }

  // ── Web helpers ───────────────────────────────────────────────────────────

  Map<String, dynamic> _webLoadUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_kWebUsersKey);
    if (raw == null) return {};
    try {
      return Map<String, dynamic>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return {};
    }
  }
}
