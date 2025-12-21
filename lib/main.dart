import 'package:flutter/material.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';
import 'package:padelin_aja_mobile/screens/home_page.dart'; 

void main() {
  runApp(const PadelInAjaApp());
}

class PadelInAjaApp extends StatelessWidget {
  const PadelInAjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) {
        CookieRequest request = CookieRequest();
        return request;
      },
      child: MaterialApp(
        title: 'PadelInAja',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6A1B9A), 
          ),
        ),
        home: const MyHomePage(), 
      ),
    );
  }
}