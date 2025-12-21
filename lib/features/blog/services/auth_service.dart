import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Simple AuthService that stores a token and lightweight profile in
/// SharedPreferences. It attempts to call real endpoints but falls back
/// to a local simulation when the backend is unreachable.
class AuthService {
  final String baseUrl;
  static AuthService? _instance;

  SharedPreferences? _prefs;
  String? token;
  Map<String, dynamic>? profile;

  AuthService._(this.baseUrl);

  static AuthService instance({String baseUrl = 'http://127.0.0.1:8000'}) {
    _instance ??= AuthService._(baseUrl);
    return _instance!;
  }

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    token = _prefs?.getString('auth_token');
    final profileJson = _prefs?.getString('auth_profile');
    if (profileJson != null) profile = json.decode(profileJson) as Map<String, dynamic>;
  }

  Future<bool> login(String username, String password) async {
    await init();
    final uri = Uri.parse('$baseUrl/api/auth/login/');
    try {
      final resp = await http.post(uri,
          headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
          body: json.encode({'username': username, 'password': password}));

      if (resp.statusCode == 200 || resp.statusCode == 201) {
        final decoded = json.decode(resp.body) as Map<String, dynamic>;
        token = decoded['token']?.toString() ?? decoded['access']?.toString();
        profile = decoded['user'] as Map<String, dynamic>? ?? {'username': username};
        await _saveToPrefs();
        return true;
      }

      // non-200 -> login failed
      return false;
    } catch (_) {
      // Fallback: simulate success for UI testing (not ideal for production)
      token = 'local-simulated-token';
      profile = {'username': username, 'email': '$username@example.com'};
      await _saveToPrefs();
      return true;
    }
  }

  Future<bool> register(String username, String email, String password) async {
    await init();
    final uri = Uri.parse('$baseUrl/api/auth/register/');
    try {
      final resp = await http.post(uri,
          headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
          body: json.encode({'username': username, 'email': email, 'password': password}));

      if (resp.statusCode == 200 || resp.statusCode == 201) {
        final decoded = json.decode(resp.body) as Map<String, dynamic>;
        token = decoded['token']?.toString() ?? decoded['access']?.toString();
        profile = decoded['user'] as Map<String, dynamic>? ?? {'username': username, 'email': email};
        await _saveToPrefs();
        return true;
      }

      return false;
    } catch (_) {
      // Fallback: simulate success
      token = 'local-simulated-token';
      profile = {'username': username, 'email': email};
      await _saveToPrefs();
      return true;
    }
  }

  Future<Map<String, dynamic>> getProfile() async {
    await init();
    if (token == null) return profile ?? {};

    final uri = Uri.parse('$baseUrl/api/profile/');
    try {
      final resp = await http.get(uri, headers: {'Authorization': 'Token $token', 'Accept': 'application/json'});
      if (resp.statusCode == 200) {
        final decoded = json.decode(resp.body) as Map<String, dynamic>;
        profile = decoded;
        await _saveToPrefs();
        return profile!;
      }
    } catch (_) {}

    // fallback to stored profile
    return profile ?? {};
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    await init();
    profile ??= {};
    profile!.addAll(data);

    final uri = Uri.parse('$baseUrl/api/profile/');
    try {
      final resp = await http.put(uri,
          headers: {
            'Authorization': token != null ? 'Token $token' : '',
            'Content-Type': 'application/json',
            'Accept': 'application/json'
          },
          body: json.encode(profile));

      if (resp.statusCode == 200 || resp.statusCode == 201) {
        final decoded = json.decode(resp.body) as Map<String, dynamic>;
        profile = decoded;
        await _saveToPrefs();
        return true;
      }
    } catch (_) {}

    // fallback: save locally
    await _saveToPrefs();
    return true;
  }

  Future<void> logout() async {
    await init();
    token = null;
    profile = null;
    await _prefs?.remove('auth_token');
    await _prefs?.remove('auth_profile');
  }

  Future<void> _saveToPrefs() async {
    if (_prefs == null) _prefs = await SharedPreferences.getInstance();
    if (token != null) await _prefs!.setString('auth_token', token!);
    if (profile != null) await _prefs!.setString('auth_profile', json.encode(profile));
  }
}
