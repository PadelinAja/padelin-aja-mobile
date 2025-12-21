import 'package:flutter/material.dart';
import '../models/venue_model.dart';

class AddVenuePage extends StatefulWidget {
  const AddVenuePage({super.key});

  @override
  State<AddVenuePage> createState() => _AddVenuePageState();
}

class _AddVenuePageState extends State<AddVenuePage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _cityController = TextEditingController();
  final _addressController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _facilitiesController = TextEditingController();
  final _mainImgController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _facilitiesController.dispose();
    _mainImgController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      
      List<String> facilitiesList = _facilitiesController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      final newVenue = Venue(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        city: _cityController.text,
        address: _addressController.text,
        priceRange: _priceController.text,
        imageUrl: _mainImgController.text,
        publisherName: "padelinaja",
        description: _descriptionController.text,
        facilities: facilitiesList,
      );

      Navigator.pop(context, newVenue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Add New Venue", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Venue Details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF6A1B9A))),
              const SizedBox(height: 20),
              
              _buildField(_nameController, "Venue Name", "e.g., Padel Arena Jakarta"),
              _buildField(_cityController, "City", "e.g., Jakarta Selatan"),
              _buildField(_addressController, "Full Address", "Enter complete address", maxLines: 2),
              _buildField(_descriptionController, "Description", "Tell us about this venue...", maxLines: 3),
              _buildField(_priceController, "Price (Start From)", "e.g., 150000"),
              
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),

              const Text("Facilities", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildField(_facilitiesController, "Facilities (comma separated)", "e.g., Parking, Wifi, Shower", isRequired: true),

              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),

              const Text("Photos", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildField(_mainImgController, "Image URL", "https://..."),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A1B9A), // Warna Ungu Utama
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Publish Venue", 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, String hint, {bool isRequired = true, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            validator: (val) {
              if (isRequired && (val == null || val.isEmpty)) {
                return "This field is required";
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
              filled: true,
              fillColor: Colors.grey.shade50,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8), 
                borderSide: BorderSide(color: Colors.grey.shade300)
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8), 
                borderSide: BorderSide(color: Colors.grey.shade300)
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8), 
                borderSide: const BorderSide(color: Color(0xFF6A1B9A), width: 2)
              ),
            ),
          ),
        ],
      ),
    );
  }
}