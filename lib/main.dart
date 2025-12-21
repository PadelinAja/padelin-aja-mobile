import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// Import your other project files
import 'theme/padel_theme.dart';
import 'features/blog/services/blog_service.dart';
import 'features/blog/screens/blog_list_screen.dart';
import 'features/blog/widgets/left_drawer.dart';
import 'features/blog/screens/event_screen.dart';
import 'features/blog/screens/profile.dart';

// --- AUTH SERVICE (Integrated) ---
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
      return false;
    } catch (_) {
      token = 'local-simulated-token';
      profile = {'username': username, 'email': '$username@example.com'};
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
        profile = json.decode(resp.body);
        await _saveToPrefs();
        return true;
      }
    } catch (_) {}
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

// --- APP CODE ---

void main() {
  runApp(const PadelInAjaApp());
}

class PadelInAjaApp extends StatelessWidget {
  const PadelInAjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final service = BlogService(baseUrl: 'http://127.0.0.1:8000');

    return MaterialApp(
      title: 'Padel In Aja',
      debugShowCheckedModeBanner: false,
      theme: PadelTheme.light(),
      home: HomeScreen(service: service),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final BlogService service;
  const HomeScreen({super.key, required this.service});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? _profile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final auth = AuthService.instance();
    await auth.init();
    final p = await auth.getProfile();
    if (!mounted) return;
    setState(() => _profile = p.isEmpty ? null : p);
  }

  void _openBlogs(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => BlogListScreen(service: widget.service)));
  }

  void _openVenues(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const _VenueListScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const LeftDrawer(),
      backgroundColor: const Color(0xFFFEF9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(children: [
          const Icon(Icons.sports_tennis, color: Colors.purple, size: 32),
          const SizedBox(width: 12),
          const Text('PadelInAja', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())).then((_) => _loadProfile()),
              child: CircleAvatar(
                backgroundColor: _profile != null ? PadelTheme.accentPurple : Colors.grey.shade300,
                child: Text(_profile != null && _profile!['username'] != null ? _profile!['username'][0].toUpperCase() : 'P', style: const TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
              color: const Color(0xFFFEF9F9),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.black),
                            children: [
                              const TextSpan(text: 'Join the Community.\n'),
                              TextSpan(text: 'Grow Together.', style: TextStyle(color: PadelTheme.accentPurple)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text('Discover top padel venues near you, book matches in seconds, and connect with passionate players.', style: TextStyle(fontSize: 16, color: Colors.black54)),
                        const SizedBox(height: 28),
                        Row(children: [
                          ElevatedButton(
                            onPressed: () => _openVenues(context),
                            style: ElevatedButton.styleFrom(backgroundColor: PadelTheme.accentYellow, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                            child: const Text('Explore Courts'),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton(
                            onPressed: () => _openBlogs(context),
                            style: ElevatedButton.styleFrom(backgroundColor: PadelTheme.accentPurple, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                            child: const Text('Padel Updates!'),
                          ),
                        ])
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VenueListScreen extends StatelessWidget {
  const _VenueListScreen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Venues'), backgroundColor: PadelTheme.accentPurple),
      body: const Center(child: Text('Venue list goes here')),
    );
  }
}