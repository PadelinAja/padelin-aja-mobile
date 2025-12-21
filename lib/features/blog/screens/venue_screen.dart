import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/venue_card.dart';
import 'add_venue_page.dart';
import 'venue_detail.dart';

class VenueListPage extends StatefulWidget {
  const VenueListPage({super.key});

  @override
  State<VenueListPage> createState() => _VenueListPageState();
}

class _VenueListPageState extends State<VenueListPage> {
  bool isPublisher = true;

  // 1. Controllers to capture text input
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  final List<Venue> _allVenues = [
    Venue(
      id: "1",
      name: "Padel Arena Jakarta (PAJ)",
      city: "Jakarta",
      address: "Jl. Lebak Bulus Raya No.35, Lb. Bulus, Kec. Cilandak, Kota Jakarta Selatan",
      priceRange: "250000",
      imageUrl: "https://via.placeholder.com/150",
      publisherName: "marx_most_loyal_cadre",
      description: "Lapangan Padel terbaik di Jakarta Selatan dengan standar internasional.",
      facilities: ["ParkingSpace", "AirCon", "Toilet", "Shower"],
    ),
    Venue(
      id: "2",
      name: "Futton Sport Club",
      city: "Jakarta",
      address: "Jl. Kemajuan No.1 6, Petukangan Sel., Kec. Pesanggrahan",
      priceRange: "230000",
      imageUrl: "https://via.placeholder.com/150",
      publisherName: "marx_most_loyal_cadre",
      description: "Sport club nyaman dengan area cafe.",
      facilities: ["Cafe", "Parking", "Wifi"],
    ),
  ];

  // 2. This list will hold the filtered results
  List<Venue> _filteredVenues = [];

  @override
  void initState() {
    super.initState();
    _filteredVenues = _allVenues; // Initially show all
  }

  // 3. Logic to filter the list
  void _filterVenues() {
    setState(() {
      _filteredVenues = _allVenues.where((venue) {
        final matchesName = venue.name.toLowerCase().contains(_nameController.text.toLowerCase());
        final matchesLocation = venue.city.toLowerCase().contains(_locationController.text.toLowerCase()) || 
                                venue.address.toLowerCase().contains(_locationController.text.toLowerCase());
        final matchesPrice = venue.priceRange.contains(_priceController.text);

        return matchesName && matchesLocation && matchesPrice;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(isPublisher ? Icons.person : Icons.person_outline),
            onPressed: () => setState(() => isPublisher = !isPublisher),
          )
        ],
        title: const Text("PadelinAja", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black),
                  children: [
                    TextSpan(text: "BOOK YOUR "),
                    TextSpan(text: "VENUE", style: TextStyle(color: Color(0xFF6A1B9A))),
                    TextSpan(text: " NOW"),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: ElevatedButton(
                      onPressed: _filterVenues, // Trigger filtering
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A1B9A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text("Search Venue", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  if (isPublisher) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (c) => const AddVenuePage()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE100),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text("Add Venue", style: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 32),
              // 4. Use the filtered list here
              _filteredVenues.isEmpty 
                ? const Center(child: Text("No venues found"))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _filteredVenues.length,
                    itemBuilder: (ctx, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: VenueCard(
                        venue: _filteredVenues[i],
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (c) => VenueDetailPage(venue: _filteredVenues[i], isPublisher: isPublisher)
                          ));
                        },
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Column(
      children: [
        _searchInput("Search for a venue name", _nameController),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _searchInput("Location", _locationController)),
            const SizedBox(width: 12),
            Expanded(child: _searchInput("Price Range", _priceController)),
          ],
        )
      ],
    );
  }

  Widget _searchInput(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      onChanged: (_) => _filterVenues(), // Optional: Filter as the user types
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        prefixIcon: const Icon(Icons.search, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}