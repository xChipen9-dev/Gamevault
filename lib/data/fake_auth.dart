import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/perfil_usuario.dart';

class FakeAuthStore {
  static const _kUsers = 'gv_users_v1';
  static const _kSession = 'gv_session_v1';

  static PerfilUsuario? perfilActual;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionJson = prefs.getString(_kSession);
    if (sessionJson == null) {
      perfilActual = null;
      return;
    }
    try {
      perfilActual = PerfilUsuario.fromMap(jsonDecode(sessionJson));
    } catch (_) {
      perfilActual = null;
      await prefs.remove(_kSession);
    }
  }

  static bool get isLogged => perfilActual != null;

  // USUARIOS
  static Future<List<Map<String, dynamic>>> _loadUsersRaw() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kUsers);
    if (raw == null || raw.trim().isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  static Future<void> _saveUsersRaw(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUsers, jsonEncode(users));
  }

  static Future<bool> emailExiste(String email) async {
    final e = email.trim().toLowerCase();
    final users = await _loadUsersRaw();
    return users.any((u) => (u['email'] ?? '').toString().toLowerCase() == e);
  }

  // REGISTRO
  static Future<void> register({
    required PerfilUsuario perfil,
    required String password,
  }) async {
    final email = perfil.email.trim().toLowerCase();
    if (email.isEmpty || !email.contains('@')) {
      throw Exception('Email inválido');
    }
    if (password.trim().length < 3) {
      throw Exception('Contraseña demasiado corta');
    }

    final users = await _loadUsersRaw();
    final existe = users.any((u) => (u['email'] ?? '').toString().toLowerCase() == email);
    if (existe) throw Exception('Ese email ya está registrado');

    final userMap = <String, dynamic>{
      'perfil': perfil.toMap(),
      'password': password, 
    };

    users.add(userMap);
    await _saveUsersRaw(users);

    await _saveSession(perfil);
  }

  // LOGIN
  static Future<void> login({
    required String email,
    required String password,
  }) async {
    final e = email.trim().toLowerCase();
    final p = password.trim();

    final users = await _loadUsersRaw();
    final match = users.where((u) => (u['email'] ?? '').toString().toLowerCase() == e).toList();

    Map<String, dynamic>? user;
    for (final u in users) {
      final perfil = (u['perfil'] is Map) ? Map<String, dynamic>.from(u['perfil']) : null;
      final pe = (perfil?['email'] ?? '').toString().toLowerCase();
      if (pe == e) {
        user = u;
        break;
      }
    }
    user ??= match.isNotEmpty ? match.first : null;

    if (user == null) throw Exception('No existe una cuenta con ese email');

    final savedPass = (user['password'] ?? '').toString();
    if (savedPass != p) throw Exception('Contraseña incorrecta');

    final perfilMap = Map<String, dynamic>.from(user['perfil'] as Map);
    final perfil = PerfilUsuario.fromMap(perfilMap);

    await _saveSession(perfil);
  }

// LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    perfilActual = null;
    await prefs.remove(_kSession);
  }

// SESION
  static Future<void> _saveSession(PerfilUsuario perfil) async {
    final prefs = await SharedPreferences.getInstance();
    perfilActual = perfil;
    await prefs.setString(_kSession, jsonEncode(perfil.toMap()));
  }
}
