import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ReviewSection extends StatefulWidget {
  final String venueId;
  final VoidCallback onReviewSubmitted;

  const ReviewSection({super.key, required this.venueId, required this.onReviewSubmitted});

  @override
  State<ReviewSection> createState() => _ReviewSectionState();
}

class _ReviewSectionState extends State<ReviewSection> {
  final _formKey = GlobalKey<FormState>();
  int _selectedScore = 0;
  bool _isLoading = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  
  final String baseUrl = "http://127.0.0.1:8000"; 

  Future<void> _submitReview() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedScore == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a star rating")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/rate/'),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: {
          'type': 'venue',
          'id': widget.venueId,
          'score': _selectedScore.toString(),
          'comment': _commentController.text,
          'name': _nameController.text,
        },
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        if (result['success'] == true) {
          widget.onReviewSubmitted();
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(backgroundColor: Colors.green, content: Text("Review Submitted Successfully!")),
          );
          
          _nameController.clear();
          _commentController.clear();
          setState(() => _selectedScore = 0);
        }
      }
    } catch (e) {
      debugPrint("Upload Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepPurple.withOpacity(0.1)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Write a Review", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
            const SizedBox(height: 15),

            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Your Name",
                prefixIcon: const Icon(Icons.person_outline),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              validator: (v) => v!.isEmpty ? "Please enter your name" : null,
            ),
            const SizedBox(height: 15),

            const Text("Rating", style: TextStyle(fontWeight: FontWeight.w500)),
            Row(
              children: List.generate(5, (i) => IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  i < _selectedScore ? Icons.star_rounded : Icons.star_outline_rounded, 
                  color: Colors.amber, 
                  size: 32
                ),
                onPressed: () => setState(() => _selectedScore = i + 1),
              )),
            ),
            const SizedBox(height: 15),

            TextFormField(
              controller: _commentController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Your Comment",
                alignLabelWithHint: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: _isLoading ? null : _submitReview,
                child: _isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text("Post Review", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}