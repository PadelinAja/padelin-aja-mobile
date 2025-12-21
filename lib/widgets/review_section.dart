import 'package:flutter/material.dart';
import 'package:padelin_aja_mobile/models/review.dart';

class ReviewSection extends StatefulWidget {
  final String venueId;
  const ReviewSection({super.key, required this.venueId});

  @override
  State<ReviewSection> createState() => _ReviewSectionState();
}

class _ReviewSectionState extends State<ReviewSection> {
  final _formKey = GlobalKey<FormState>();
  int _selectedScore = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();

  final List<Review> _dummyReviews = [
    Review(
      anonymousName: "John Doe",
      score: 5,
      comment: "Amazing court! Very well maintained.",
      createdAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Reviews", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Divider(),
        
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: "Your Name"),
                    validator: (value) => value!.isEmpty ? "Please enter your name" : null,
                  ),
                  Row(
                    children: List.generate(5, (index) => IconButton(
                      icon: Icon(
                        index < _selectedScore ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                      ),
                      onPressed: () => setState(() => _selectedScore = index + 1),
                    )),
                  ),
                  TextFormField(
                    controller: _commentController,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: "Share your experience..."),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6A1B9A)),
                    onPressed: () {
                      if (_formKey.currentState!.validate() && _selectedScore > 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Review Submitted Successfully!")),
                        );
                      }
                    },
                    child: const Text("Submit Review", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _dummyReviews.length,
          itemBuilder: (context, index) {
            final review = _dummyReviews[index];
            return ListTile(
              title: Text(review.anonymousName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(review.comment),
              trailing: Text("★ ${review.score}/5"),
            );
          },
        ),
      ],
    );
  }
}