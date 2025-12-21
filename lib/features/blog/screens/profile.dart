import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'edit_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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

  @override
  Widget build(BuildContext context) {
    final username = _profile != null ? (_profile!['username'] ?? 'User') : 'User';
    final email = _profile != null ? (_profile!['email'] ?? '') : '';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), backgroundColor: Colors.white, foregroundColor: Colors.black),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 36, child: Text(username[0].toUpperCase(), style: const TextStyle(fontSize: 24))),
                const SizedBox(width: 16),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(username, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(email, style: const TextStyle(color: Colors.grey))]),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditProfileScreen())).then((_) => _loadProfile()), child: const Text('Edit Profile')),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () async { await AuthService.instance().logout(); setState(() => _profile = null); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logged out'))); }, child: const Text('Log out')),
          ],
        ),
      ),
    );
  }
}