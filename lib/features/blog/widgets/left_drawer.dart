import 'package:flutter/material.dart';
import '../screens/event_screen.dart';
import '../screens/venue_screen.dart'; // Make sure this exports VenueListPage
import '../screens/blog_list_screen.dart';
import '../services/blog_service.dart';
import '../screens/login.dart';
import '../screens/register.dart';
import '../screens/profile.dart';
import '../screens/edit_profile.dart';
import '../services/auth_service.dart';

const Color kPrimaryPurple = Color(0xFF6A1B9A);

class LeftDrawer extends StatefulWidget {
  const LeftDrawer({super.key});

  @override
  State<LeftDrawer> createState() => _LeftDrawerState();
}

class _LeftDrawerState extends State<LeftDrawer> {
  Map<String, dynamic>? _profile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final auth = AuthService.instance();
      await auth.init();
      final p = await auth.getProfile();
      if (!mounted) return;
      setState(() => _profile = p.isEmpty ? null : p);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: kPrimaryPurple),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white24,
                      child: Text(
                        _profile != null && _profile!['username'] != null
                            ? _profile!['username'][0].toUpperCase()
                            : 'P',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(_profile != null && _profile!['username'] != null ? _profile!['username'] : 'PadelinAja',
                              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text(_profile != null && _profile!['email'] != null ? _profile!['email'] : 'Find your next match',
                              style: const TextStyle(color: Colors.white70, fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: kPrimaryPurple),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
          ListTile(
            leading: const Icon(Icons.stadium, color: kPrimaryPurple),
            title: const Text('Venue'),
            onTap: () {
              Navigator.pop(context);
              // REMOVED 'const' and corrected class name
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const VenueListPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.article, color: kPrimaryPurple),
            title: const Text('Blog'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => BlogListScreen(service: BlogService(baseUrl: 'http://127.0.0.1:8000'))),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.event, color: kPrimaryPurple),
            title: const Text('Event'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const EventScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: kPrimaryPurple),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: kPrimaryPurple),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Logged out successfully!")),
              );
            },
          ),
        ],
      ),
    );
  }
}