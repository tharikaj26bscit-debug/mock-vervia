import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class VerviaStorage {
  static const _kPracticed = 'vervia_practiced_ids';
  static const _kBookmarked = 'vervia_bookmarked_ids';
  static const _kCompletedMocks = 'vervia_completed_mocks';
  static const _kUsers = 'vervia_users_map';
  static const _kSessionEmail = 'vervia_session_email';

  /// Lightweight deterministic hash so passwords are never stored as plain text.
  static String hashPassword(String password) {
    const salt = 'vervia_v1_salt::';
    final bytes = utf8.encode('$salt$password');
    var h = 0x811c9dc5;
    for (final b in bytes) {
      h ^= b;
      h = (h * 0x01000193) & 0xffffffff;
    }
    return h.toRadixString(16).padLeft(8, '0');
  }

  static Future<SharedPreferences?> _prefs() async {
    try {
      return await SharedPreferences.getInstance();
    } catch (_) {
      return null;
    }
  }

  static Future<Set<String>> loadPracticed() async {
    final prefs = await _prefs();
    final list = prefs?.getStringList(_kPracticed);
    return list != null ? list.toSet() : {'q2', 'q3'};
  }

  static Future<void> savePracticed(Set<String> ids) async {
    final prefs = await _prefs();
    await prefs?.setStringList(_kPracticed, ids.toList());
  }

  static Future<Set<String>> loadBookmarked() async {
    final prefs = await _prefs();
    final list = prefs?.getStringList(_kBookmarked);
    return list != null ? list.toSet() : {'q1'};
  }

  static Future<void> saveBookmarked(Set<String> ids) async {
    final prefs = await _prefs();
    await prefs?.setStringList(_kBookmarked, ids.toList());
  }

  static Future<int> loadCompletedMocks() async {
    final prefs = await _prefs();
    return prefs?.getInt(_kCompletedMocks) ?? 0;
  }

  static Future<void> saveCompletedMocks(int count) async {
    final prefs = await _prefs();
    await prefs?.setInt(_kCompletedMocks, count);
  }

  static Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await _prefs();
    if (prefs == null) return;
    final raw = prefs.getString(_kUsers);
    final Map<String, dynamic> users =
        raw != null ? jsonDecode(raw) as Map<String, dynamic> : {};
    users[email.toLowerCase()] = {
      'name': name,
      'hash': hashPassword(password),
    };
    await prefs.setString(_kUsers, jsonEncode(users));
    await prefs.setString(_kSessionEmail, email.toLowerCase());
  }

  static Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    final prefs = await _prefs();
    if (prefs == null) return true;
    final raw = prefs.getString(_kUsers);
    if (raw == null) return true;
    final users = jsonDecode(raw) as Map<String, dynamic>;
    final entry = users[email.toLowerCase()];
    if (entry is Map<String, dynamic>) {
      final ok = entry['hash'] == hashPassword(password);
      if (ok) {
        await prefs.setString(_kSessionEmail, email.toLowerCase());
      }
      return ok;
    }
    return true;
  }

  static Future<void> clearSession() async {
    final prefs = await _prefs();
    await prefs?.remove(_kSessionEmail);
  }
}
