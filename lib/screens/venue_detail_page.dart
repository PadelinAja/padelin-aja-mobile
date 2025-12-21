import 'package:flutter/material.dart';
import '../models/venue_model.dart';

class VenueDetailPage extends StatelessWidget {
  final Venue venue;
  final bool isPublisher;

  const VenueDetailPage({super.key, required this.venue, required this.isPublisher});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(venue.name), backgroundColor: Colors.white, elevation: 0, foregroundColor: Colors.black),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              venue.imageUrl, 
              height: 250, 
              width: double.infinity, 
              fit: BoxFit.cover,
              errorBuilder: (c,e,s) => Container(height: 250, color: Colors.grey[300]),
            ),
            
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                      border: Border.all(color: Colors.grey.shade100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Start From", style: TextStyle(color: Colors.grey, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          "Rp ${venue.priceRange}", 
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black)
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6A1B9A),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Text("Book Now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(venue.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.location_on, color: Color(0xFFD32F2F), size: 18),
                    const SizedBox(width: 4),
                    Text(venue.city, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ]),

                  const SizedBox(height: 30),

                  const Text("Facilities", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),
                  ...venue.facilities.map((f) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text("- $f", style: const TextStyle(fontSize: 16)),
                  )),

                  const SizedBox(height: 30),

                  const Text("Contact & Details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),
                  _detailRow("Address:", venue.address),
                  _detailRow("Contact:", "081230100068"), // Dummy sesuai screenshot
                  _detailRow("Website:", "https://www.instagram.com/...", isLink: true),

                  const SizedBox(height: 40),

                  const Text("Reviews", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),
                  
                  if (isPublisher) 
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: const Text(
                        "Logged-in publishers cannot leave reviews.",
                        style: TextStyle(color: Colors.black87, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    )
                  else 
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF6A1B9A), width: 1),
                        borderRadius: BorderRadius.circular(8),
                        color: const Color(0xFFF3E5F5), // Light Purple bg
                      ),
                      child: Column(
                        children: const [
                          Icon(Icons.rate_review, color: Color(0xFF6A1B9A), size: 40),
                          SizedBox(height: 10),
                          Text("Review Module Placeholder", style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("User (non-publisher) can review here.", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                    
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isLink = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 80, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
            child: Text(
              value, 
              style: TextStyle(
                color: isLink ? const Color(0xFF6A1B9A) : Colors.black87,
                decoration: isLink ? TextDecoration.underline : TextDecoration.none
              )
            ),
          ),
        ],
      ),
    );
  }
}