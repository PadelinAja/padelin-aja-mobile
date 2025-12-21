import 'package:flutter/material.dart';

import 'screens/login.dart';
import 'screens/register.dart';
import 'screens/profile.dart';
import 'screens/edit_profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/profile/edit': (_) => const EditProfileScreen(),
      },
    );
  }
}
