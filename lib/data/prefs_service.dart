import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  PrefsService._();

  static const _kUsersJson = 'users_json'; 
  static const _kProfileJson = 'profile_json'; 
  static const _kSessionEmail = 'session_email'; 
  static const _kFavIds = 'fav_ids'; 
  static Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  // FAVORITOS
  static Future<Set<String>> loadFavIds() async {
    final p = await _prefs();
    final list = p.getStringList(_kFavIds) ?? <String>[];
    return list.toSet();
  }

  static Future<void> saveFavIds(Set<String> ids) async {
    final p = await _prefs();
    await p.setStringList(_kFavIds, ids.toList());
  }

  // USUARIOS
  static Future<Map<String, String>> loadUsers() async {
    final p = await _prefs();
    final raw = p.getString(_kUsersJson);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, v.toString()));
  }

  static Future<void> saveUsers(Map<String, String> users) async {
    final p = await _prefs();
    await p.setString(_kUsersJson, jsonEncode(users));
  }

  // PERFIL
  static Future<Map<String, dynamic>?> loadProfileMap() async {
    final p = await _prefs();
    final raw = p.getString(_kProfileJson);
    if (raw == null || raw.isEmpty) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<void> saveProfileMap(Map<String, dynamic> map) async {
    final p = await _prefs();
    await p.setString(_kProfileJson, jsonEncode(map));
  }

  static Future<void> clearProfile() async {
    final p = await _prefs();
    await p.remove(_kProfileJson);
  }

  // SESION
  static Future<String?> loadSessionEmail() async {
    final p = await _prefs();
    return p.getString(_kSessionEmail);
  }

  static Future<void> saveSessionEmail(String email) async {
    final p = await _prefs();
    await p.setString(_kSessionEmail, email);
  }

  static Future<void> clearSession() async {
    final p = await _prefs();
    await p.remove(_kSessionEmail);
  }
}
