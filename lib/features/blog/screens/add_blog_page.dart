import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/blog_service.dart';
import '../../../theme/padel_theme.dart';
import '../widgets/left_drawer.dart';

class AddBlogPage extends StatefulWidget {
  final BlogService service;

  const AddBlogPage({super.key, required this.service});

  @override
  State<AddBlogPage> createState() => _AddBlogPageState();
}

class _AddBlogPageState extends State<AddBlogPage> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _contentController = TextEditingController();
  final _imageUrlController = TextEditingController();
  bool _submitting = false;

  String _selectedCategory = 'News';
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (!context.mounted) return;
    if (picked != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        setState(() => _selectedDate = DateTime(
            picked.year, picked.month, picked.day, time.hour, time.minute));
      }
    }
  }

  String _formatDate(DateTime d) {
    final date = '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    final time = '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    return '$date $time';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const LeftDrawer(),
      appBar: AppBar(
        title: const Text('Add New Article'),
        backgroundColor: PadelTheme.accentPurple,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: _inputDecoration('Title'),
                validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: _inputDecoration('Category'),
                items: ['News', 'Tips', 'Event', 'Tutorial']
                    .map((val) => DropdownMenuItem(value: val, child: Text(val)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: _inputDecoration('Author'),
                validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: () => _selectDate(context),
                child: InputDecorator(
                  decoration: _inputDecoration('Publish Date & Time'),
                  child: Text(
                    _selectedDate == null ? 'Select Date & Time' : _formatDate(_selectedDate!),
                    style: TextStyle(
                        color: _selectedDate == null ? Colors.grey[600] : Colors.black),
                  ),
                ),
              ),
              if (_selectedDate == null)
                const Padding(
                  padding: EdgeInsets.only(top: 5, left: 12),
                  child: Text('Required', style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration: _inputDecoration('Content'),
                maxLines: 8,
                validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              // Image URL (optional)
              TextFormField(
                controller: _imageUrlController,
                decoration: _inputDecoration('Image URL (Optional)'),
                keyboardType: TextInputType.url,
                validator: (val) => null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PadelTheme.accentPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _submitting
                      ? null
                      : () async {
                          if (!(_formKey.currentState?.validate() ?? false) || _selectedDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please complete required fields')));
                            return;
                          }

                          final newArticle = Article(
                            title: _titleController.text,
                            content: _contentController.text,
                            category: _selectedCategory,
                            author: _authorController.text,
                            date: _selectedDate!,
                            imageUrl: _imageUrlController.text.isEmpty ? null : _imageUrlController.text,
                          );

                          setState(() => _submitting = true);
                          try {
                            final created = await widget.service.createArticle(newArticle);
                            if (!mounted) return;
                            Navigator.pop(context, created);
                          } catch (e) {
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to create article: $e')));
                          } finally {
                            if (mounted) setState(() => _submitting = false);
                          }
                        },
                  child: const Text('Submit Article', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
