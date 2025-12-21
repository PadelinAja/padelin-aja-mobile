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
  
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageUrlController = TextEditingController();
  
  List<Venue> _venues = []; 
  
  String _selectedType = "Fun Match";
  Venue? _selectedVenue;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    fetchVenues();
  }

  Future<void> fetchVenues() async {
    final url = Uri.parse('http://127.0.0.1:8000/api/venues/'); 
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _venues = data.map((json) => Venue.fromJson(json)).toList();
        });
      }
    } catch (e) {}
  }

  Future<void> submitEvent() async {
    final url = Uri.parse('http://127.0.0.1:8000/create-event-flutter/');
    
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": _nameController.text,
        "price": _priceController.text,
        "date": _selectedDate!.toIso8601String(),
        "venue_id": _selectedVenue!.id,
        "type": _selectedType,
        "image_url": _imageUrlController.text,
      }),
    );

    if (response.statusCode == 200) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Event Saved!")));
      Navigator.pop(context, true);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: ${response.body}")));
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (!context.mounted) return;
    if (picked != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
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
      appBar: AppBar(title: const Text("Add New Event"), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: _nameController, 
                decoration: _inputDecoration("Event Name"), 
                validator: (val) => (val == null || val.isEmpty) ? "Required" : null
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: _inputDecoration("Category"), 
                items: ["Fun Match", "Tournament", "Sparring"].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(), 
                onChanged: (val) => setState(() => _selectedType = val!)
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Venue>(
                value: _selectedVenue,
                decoration: _inputDecoration("Venue"),
                hint: const Text("Select a Venue"),
                isExpanded: true,
                items: _venues.map((venue) => DropdownMenuItem(value: venue, child: Text("${venue.name} (${venue.city})", overflow: TextOverflow.ellipsis))).toList(),
                onChanged: (val) => setState(() => _selectedVenue = val),
                validator: (val) => val == null ? "Please select a venue" : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: () => _selectDate(context), 
                child: InputDecorator(
                  decoration: _inputDecoration("Date & Time", icon: Icons.calendar_today), 
                  child: Text(
                    _selectedDate == null ? "Select Date & Time" : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} ${_selectedDate!.hour}:${_selectedDate!.minute}",
                    style: TextStyle(color: _selectedDate == null ? Colors.grey[600] : Colors.black)
                  )
                )
              ),
              if (_selectedDate == null) const Padding(padding: EdgeInsets.only(top: 5, left: 12), child: Text("Required", style: TextStyle(color: Colors.red, fontSize: 12))),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController, 
                decoration: _inputDecoration("Price (Rp)"), 
                keyboardType: TextInputType.number, 
                validator: (val) => (val == null || val.isEmpty || int.tryParse(val) == null) ? "Invalid price" : null
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageUrlController, 
                decoration: _inputDecoration("Image URL (Optional)"), 
                keyboardType: TextInputType.url, 
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPurple, padding: const EdgeInsets.symmetric(vertical: 16)),
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _selectedDate != null) {
                      if (_selectedDate!.isBefore(DateTime.now())) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error: Date cannot be in the past!")));
                        return;
                      }
                      submitEvent();
                    }
                  },
                  child: const Text("Submit Event", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)
    );
  }
}