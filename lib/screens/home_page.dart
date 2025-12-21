import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:padelin_aja_mobile/widgets/left_drawer.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color purpleTheme = Color(0xFF6A1B9A);
    const Color yellowTheme = Color(0xFFFFED2C);

    return Scaffold(
      backgroundColor: const Color(0xFFFEF9F9),
      appBar: AppBar(
        title: const Text(
          'PadelinAja',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: purpleTheme,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const LeftDrawer(),
      body: ListView(
        children: [
          // --- HERO SECTION ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Join the Community.",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2D2D2D),
                    height: 1.2,
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: AnimatedTextKit(
                    repeatForever: true,
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'Play Together.',
                        textStyle: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: purpleTheme,
                        ),
                        speed: const Duration(milliseconds: 120),
                      ),
                      TypewriterAnimatedText(
                        'Grow Together.',
                        textStyle: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: yellowTheme,
                        ),
                        speed: const Duration(milliseconds: 120),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Discover top padel venues near you, book matches in seconds, and connect with passionate players across Java.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF444444),
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: yellowTheme,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: const Text("Explore Courts", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: purpleTheme,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: const Text("Padel Updates!", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- TOP VENUES SECTION ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF2D2D2D)),
                    children: [
                      TextSpan(text: "Top "),
                      TextSpan(text: "Venues", style: TextStyle(color: purpleTheme)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Grid for main venue cards
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                  children: List.generate(2, (index) => _buildVenueCard()),
                ),
                const SizedBox(height: 24),
                // Side Venues List
                Column(
                  children: List.generate(3, (index) => _buildSideVenueItem()),
                ),
              ],
            ),
          ),

          // --- UPCOMING MATCH SECTION ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF2D2D2D)),
                    children: [
                      TextSpan(text: "Upcoming "),
                      TextSpan(text: "Match", style: TextStyle(color: yellowTheme)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFCCCCCC), width: 2),
                  ),
                  child: const Center(
                    child: Text(
                      "Upcoming matches will be displayed here soon!",
                      style: TextStyle(fontStyle: FontStyle.italic, color: Color(0xFFAAAAAA)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // --- FOOTER ---
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                "Copyright @PadelinAja. All Rights Reserved.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVenueCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(child: Icon(Icons.image, color: Colors.grey)),
        ),
        const SizedBox(height: 8),
        const Text("Venue Name", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Text("Location", style: TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildSideVenueItem() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("City — Venue", style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                const Text("Small Venue Title", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}