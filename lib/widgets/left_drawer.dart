import 'package:flutter/material.dart';
import 'package:padelinaja_mobile/screens/event_screen.dart';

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

          ListTile(
            leading: const Icon(Icons.event, color: kPrimaryPurple),
            title: const Text('Events'),
            onTap: () {
              Navigator.pop(context);

              if (ModalRoute.of(context)?.settings.name != '/events') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const EventScreen()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
