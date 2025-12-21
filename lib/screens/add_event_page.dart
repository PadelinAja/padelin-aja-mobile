import 'package:flutter/material.dart';
import 'package:padelinaja_mobile/models/models.dart';
//import '../models/venue_model.dart';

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
  
  String _selectedType = "Fun Match";
  Venue? _selectedVenue;
  DateTime? _selectedDate;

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
    if (existingVenues.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("Add New Event"), backgroundColor: Colors.white, foregroundColor: Colors.black),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.store_mall_directory, size: 80, color: Colors.grey),
                const SizedBox(height: 20),
                const Text("No Venues Available", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text("You cannot create an event because there are no venues registered yet.", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPurple, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Go Back", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      );
    }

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
                validator: (val) {
                  if (val == null || val.isEmpty) return "Required";
                  return null;
                }
              ),
              const SizedBox(height: 16),
              
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: _inputDecoration("Category"), 
                items: ["Fun Match", "Tournament", "Sparring"].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(), 
                onChanged: (val) {
                  setState(() {
                    _selectedType = val!;
                  });
                }
              ),
              const SizedBox(height: 16),
              
              DropdownButtonFormField<Venue>(
                initialValue: _selectedVenue,
                decoration: _inputDecoration("Venue"),
                hint: const Text("Select a Venue"),
                isExpanded: true,
                items: existingVenues.map((venue) => DropdownMenuItem(value: venue, child: Text("${venue.name} (${venue.city})", overflow: TextOverflow.ellipsis))).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedVenue = val;
                  });
                },
                validator: (val) {
                  if (val == null) return "Please select a venue";
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              InkWell(
                onTap: () => _selectDate(context), 
                child: InputDecorator(
                  decoration: _inputDecoration("Date & Time"), 
                  child: Text(
                    _selectedDate == null ? "Select Date & Time" : dateFormatter.format(_selectedDate!), 
                    style: TextStyle(color: _selectedDate == null ? Colors.grey[600] : Colors.black)
                  )
                )
              ),
              if (_selectedDate == null) 
                 const Padding(padding: EdgeInsets.only(top: 5, left: 12), child: Text("Required", style: TextStyle(color: Colors.red, fontSize: 12))),
              
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController, 
                decoration: _inputDecoration("Price (Rp)"), 
                keyboardType: TextInputType.number, 
                validator: (val) {
                  if (val == null || val.isEmpty || int.tryParse(val) == null) return "Invalid price";
                  return null;
                }
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageUrlController, 
                decoration: _inputDecoration("Image URL (Optional)"), 
                keyboardType: TextInputType.url, 
                validator: (val) => null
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
                      
                      final newEvent = Event(
                        id: DateTime.now().toString(),
                        name: _nameController.text,
                        type: _selectedType,
                        date: _selectedDate!,
                        venue: _selectedVenue!,
                        price: int.parse(_priceController.text),
                        imageUrl: _imageUrlController.text.isEmpty ? null : _imageUrlController.text
                      );
                      
                      Navigator.pop(context, newEvent);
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

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)), filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12));
  }
}