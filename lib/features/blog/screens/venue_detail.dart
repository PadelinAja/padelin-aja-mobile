import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add this for date formatting
import '../models/models.dart';
import '../widgets/review_section.dart'; // Import your review widget

class VenueDetailPage extends StatefulWidget {
  final Venue venue;
  final bool isPublisher;

  const VenueDetailPage({super.key, required this.venue, required this.isPublisher});

  @override
  State<VenueDetailPage> createState() => _VenueDetailPageState();
}

class _VenueDetailPageState extends State<VenueDetailPage> {
  // Helper to build individual review items in the list
  Widget _buildReviewItem(Review review) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(review.anonymousName, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Row(
                children: List.generate(5, (index) => Icon(
                  index < review.score ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 18,
                  color: Colors.amber,
                )),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(review.comment, style: const TextStyle(color: Colors.black87, fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            DateFormat("dd MMM yyyy").format(review.createdAt),
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.venue.name),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Venue Image
            Image.network(
              widget.venue.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(height: 250, color: Colors.grey[300]),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price and Book Button Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                      ],
                      border: Border.all(color: Colors.grey.shade100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Start From", style: TextStyle(color: Colors.grey, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          "Rp ${widget.venue.priceRange}",
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black),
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
                            child: const Text("Book Now", 
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                  Text(widget.venue.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.location_on, color: Color(0xFFD32F2F), size: 18),
                    const SizedBox(width: 4),
                    Text(widget.venue.city, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ]),

                  const SizedBox(height: 30),
                  const Text("Facilities", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),
                  ...widget.venue.facilities.map((f) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text("- $f", style: const TextStyle(fontSize: 16)),
                      )),

                  const SizedBox(height: 30),
                  const Text("Contact & Details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),
                  _detailRow("Address:", widget.venue.address),
                  _detailRow("Contact:", "081230100068"),
                  _detailRow("Website:", "https://www.instagram.com/...", isLink: true),

                  const SizedBox(height: 40),
                  const Text("Reviews", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Divider(),

                  // Display List of Existing Reviews
                  if (widget.venue.reviews.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text("No reviews yet. Be the first to rate!", style: TextStyle(color: Colors.grey)),
                    )
                  else
                    ...widget.venue.reviews.map((r) => _buildReviewItem(r)),

                  const SizedBox(height: 20),

                  // Review Input Logic
                  if (widget.isPublisher)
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
                    ReviewSection(
                      venueId: widget.venue.id,
                      onReviewSubmitted: () {
                        // This triggers when user clicks "Post Review" successfully
                        // You can add logic here to re-fetch venue data if needed
                      },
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
                decoration: isLink ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}