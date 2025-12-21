import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/models.dart';

const Color kPrimaryPurple = Color(0xFF6A1B9A);

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  String _selectedType = "Fun Match";
  DateTime _selectedDate = DateTime.now();
  
  List<Venue> _venues = [];
  String? _selectedVenueId;

  @override
  void initState() {
    super.initState();
    fetchVenues();
  }

  Future<void> fetchVenues() async {
    try {
      final response = await http.get(Uri.parse('http://127.0.0.1:8000/api/venues/'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _venues = data.map((json) => Venue.fromJson(json)).toList();
          if (_venues.isNotEmpty) {
            _selectedVenueId = _venues[0].id;
          }
        });
      }
    } catch (e) {
      debugPrint("Error fetching venues: $e");
    }
  }

  Future<void> submitEvent() async {
    if (!_formKey.currentState!.validate() || _selectedVenueId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all fields and select a venue")));
      return;
    }

    final url = Uri.parse('http://127.0.0.1:8000/create-event-flutter/');
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": _nameController.text,
          "price": _priceController.text,
          "type": _selectedType,
          "date": _selectedDate.toIso8601String(),
          "image_url": _imageUrlController.text,
          "venue_id": _selectedVenueId,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Event Created Successfully!")));
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Failed to create event.")));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (!context.mounted) return;
    if (picked != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
      );
      if (time != null) {
        setState(() {
          _selectedDate = DateTime(picked.year, picked.month, picked.day, time.hour, time.minute);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Event"), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
      body: _venues.isEmpty 
        ? const Center(child: CircularProgressIndicator()) 
        : Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration("Event Name"),
                validator: (val) => val!.isEmpty ? "Required" : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _selectedVenueId,
                decoration: _inputDecoration("Select Venue"),
                items: _venues.map((v) => DropdownMenuItem(value: v.id, child: Text(v.name))).toList(),
                onChanged: (val) => setState(() => _selectedVenueId = val),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _selectedType,
                decoration: _inputDecoration("Category"),
                items: ["Fun Match", "Tournament", "Sparring"].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
                onChanged: (val) => setState(() => _selectedType = val!),
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: () => _selectDate(context), 
                child: InputDecorator(
                  decoration: _inputDecoration("Date & Time", icon: Icons.calendar_today), 
                  child: Text("${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year} ${_selectedDate.hour}:${_selectedDate.minute}")
                )
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: _inputDecoration("Price"),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? "Required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageUrlController,
                decoration: _inputDecoration("Image URL"),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPurple, padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: submitEvent,
                child: const Text("Create Event", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
    );
  }

  InputDecoration _inputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, color: kPrimaryPurple) : null,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      filled: true,
      fillColor: Colors.white,
    );
  }
}