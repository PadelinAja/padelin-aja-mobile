import 'package:flutter/material.dart';
import 'package:padelinaja_mobile/models/models.dart';
//import 'package:padelinaja_mobile/models/venue_model.dart';
import 'package:padelinaja_mobile/widgets/event_widgets.dart';
import 'package:padelinaja_mobile/widgets/left_drawer.dart'; 
import 'add_event_page.dart';

const Color kPrimaryPurple = Color(0xFF6A1B9A);
const Color kAccentYellow = Color(0xFFFFD700);
const Color kBGGrey = Color(0xFFF7F7F9);

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  List<Event> events = [];
  String _searchQuery = "";
  String? _filterCity;
  String? _filterPrice;

  List<String> get availableCities => existingVenues.map((v) => v.city).toSet().toList();

  List<Event> get filteredEvents {
    return events.where((event) {
      final matchesSearch = event.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCity = _filterCity == null || event.venue.city == _filterCity;
      
      bool matchesPrice = true;
      if (_filterPrice == "<100k") {
        matchesPrice = event.price < 100000;
      } else if (_filterPrice == "100k-200k") {
        matchesPrice = event.price >= 100000 && event.price <= 200000;
      } else if (_filterPrice == ">200k") {
        matchesPrice = event.price > 200000;
      }

      return matchesSearch && matchesCity && matchesPrice;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: kBGGrey,
      appBar: AppBar(
        backgroundColor: Colors.white, 
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text("PadelinAja", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      
      drawer: const LeftDrawer(),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: kAccentYellow,
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddEventPage()));
          if (!mounted) return;
          if (result != null && result is Event) {
            setState(() {
              events.add(result);
            });
          }
        },
        label: const Text("Add Event", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.add, color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(text: const TextSpan(style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black), children: <TextSpan>[TextSpan(text: 'FIND YOUR NEXT '), TextSpan(text: 'MATCH', style: TextStyle(color: kPrimaryPurple))])),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12, runSpacing: 12,
              children: [
                Container(
                  width: screenWidth > 600 ? 300 : double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                  child: TextField(onChanged: (val) => setState(() => _searchQuery = val), decoration: const InputDecoration(hintText: "Search Event Name...", icon: Icon(Icons.search, color: Colors.grey), border: InputBorder.none)),
                ),
                _buildFilterDropdown(hint: "City", value: _filterCity, items: availableCities, onChanged: (val) => setState(() => _filterCity = val)),
                _buildFilterDropdown(hint: "Price", value: _filterPrice, items: ["<100k", "100k-200k", ">200k"], onChanged: (val) => setState(() => _filterPrice = val)),
                if (_filterCity != null || _filterPrice != null || _searchQuery.isNotEmpty) 
                  IconButton(
                    icon: const Icon(Icons.refresh, color: kPrimaryPurple), 
                    onPressed: () => setState(() { _searchQuery = ""; _filterCity = null; _filterPrice = null; })
                  )
              ],
            ),
            const SizedBox(height: 32),
            if (filteredEvents.isEmpty) 
              _buildEmptyState()
            else 
              GridView.builder(
                shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 300, childAspectRatio: 0.75, crossAxisSpacing: 20, mainAxisSpacing: 20),
                itemCount: filteredEvents.length,
                itemBuilder: (context, index) => EventCard(event: filteredEvents[index], onTap: () => showDialog(context: context, builder: (context) => EventDetailDialog(event: filteredEvents[index]))),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(child: Padding(padding: const EdgeInsets.only(top: 50.0), child: Column(children: [Icon(Icons.event_busy, size: 80, color: Colors.grey[400]), const SizedBox(height: 16), Text(events.isEmpty ? "No events added yet." : "No events match your filter.", style: TextStyle(fontSize: 18, color: Colors.grey[600]))])));
  }

  Widget _buildFilterDropdown({required String hint, required String? value, required List<String> items, required Function(String?) onChanged}) {
    return Container(width: 140, padding: const EdgeInsets.symmetric(horizontal: 16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: value, hint: Text(hint, style: const TextStyle(fontSize: 14)), isExpanded: true, items: items.isEmpty ? null : items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13)))).toList(), onChanged: onChanged, disabledHint: const Text("No Cities"))));
  }
}