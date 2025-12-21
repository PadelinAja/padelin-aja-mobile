import 'package:flutter/material.dart';
import '../screens/event_screen.dart';
import '../screens/venue_screen.dart';
// import '../screens/blog_screen.dart';
// import '../screens/home_screen.dart';

const Color kPrimaryPurple = Color(0xFF6A1B9A);

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: kPrimaryPurple,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('PadelinAja',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Find your next match',
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),

          // 1. HOME BUTTON
          ListTile(
            leading: const Icon(Icons.home, color: kPrimaryPurple),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const EventScreen()),
              );
            },
          ),

          // 2. VENUE BUTTON
          ListTile(
            leading: const Icon(Icons.stadium, color: kPrimaryPurple),
            title: const Text('Venue'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const VenueScreen()),
              );
            },
          ),

          // 3. BLOG BUTTON
          ListTile(
            leading: const Icon(Icons.article, color: kPrimaryPurple),
            title: const Text('Blog'),
            onTap: () {
              Navigator.pop(context);
              /* Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const BlogScreen()),
              ); 
              */
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Blog feature coming soon!")),
              );
            },
          ),

          // 4. EVENT BUTTON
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

          const Divider(),

          // 5. LOGOUT BUTTON
          ListTile(
            leading: const Icon(Icons.logout, color: kPrimaryPurple),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              /*
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
              */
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