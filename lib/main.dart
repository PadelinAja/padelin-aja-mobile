import 'package:flutter/material.dart';

void main() {
  runApp(const PadelInAjaApp());
}

class PadelInAjaApp extends StatelessWidget {
  const PadelInAjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Padel In Aja',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A1B9A),
          primary: const Color(0xFF6A1B9A),
          secondary: const Color(0xFFFFED2C),
        ),
        useMaterial3: true,
        fontFamily: 'Lato', 
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(child: Text('Home / Hero Section')), // homepage
    VenuePage(),                                // venues
    Center(child: Text('Articles / Blogs')),    // article_page
    Center(child: Text('Events')),               // event_page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.location_on), label: 'Venues'),
          NavigationDestination(icon: Icon(Icons.article), label: 'Blogs'),
          NavigationDestination(icon: Icon(Icons.event), label: 'Events'),
        ],
      ),
    );
  }
}

class VenuePage extends StatelessWidget {
  const VenuePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BOOK YOUR VENUE NOW', 
          style: TextStyle(fontWeight: FontWeight.black, fontSize: 18)),
      ),
      body: const Center(child: Text('Venue List Content Goes Here')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // This replaces your "Add Venue" modal
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}