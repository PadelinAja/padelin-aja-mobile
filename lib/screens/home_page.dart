import 'package:flutter/material.dart';
import 'theme/padel_theme.dart';
import 'features/blog/services/blog_service.dart';
import 'features/blog/services/auth_service.dart';
import 'features/blog/screens/blog_list_screen.dart';
import 'features/blog/widgets/left_drawer.dart';
import 'features/blog/screens/event_screen.dart';
import 'features/blog/screens/profile.dart';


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
          Image.asset('assets/images/padelin_logo.png', width: 48, height: 48),
          const SizedBox(width: 12),
          const Text('PadelInAja', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen())),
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
            // Hero section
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
                        const Text('Discover top padel venues near you, book matches in seconds, and connect with passionate players across Java.', style: TextStyle(fontSize: 16, color: Colors.black54)),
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
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset('assets/images/padelin_logo.png', fit: BoxFit.cover, height: 300),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 40),
            // Section header example
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: Align(alignment: Alignment.centerLeft, child: Text('Top Venues', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: PadelTheme.accentPurple))),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}


class _VenueListScreen extends StatelessWidget {
  const _VenueListScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const LeftDrawer(),
      appBar: AppBar(title: const Text('Venues'), backgroundColor: PadelTheme.accentPurple),
      body: const Center(child: Text('Venue list goes here')),
    );
  }
}





