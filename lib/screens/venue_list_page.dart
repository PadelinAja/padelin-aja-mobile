import 'package:flutter/material.dart';
import '../models/venue_model.dart';
import '../widgets/venue_card.dart';
import 'add_venue_page.dart';
import 'venue_detail_page.dart';

class VenueListPage extends StatefulWidget {
  const VenueListPage({super.key});

  @override
  State<VenueListPage> createState() => _VenueListPageState();
}

class _VenueListPageState extends State<VenueListPage> {
  bool isPublisher = true; 

  final List<Venue> _venues = [
    Venue(
      id: "1",
      name: "Padel Arena Jakarta (PAJ)",
      city: "Jakarta",
      address: "Jl. Lebak Bulus Raya No.35, Lb. Bulus, Kec. Cilandak, Kota Jakarta Selatan",
      priceRange: "250000",
      imageUrl: "https://lh3.googleusercontent.com/p/AF1QipN9S4Q52dK_lqS3U2vC9YlF8qZ1W1Q5Q5Q5Q5Q5=s1360-w1360-h1020", // Ganti URL asli jika ada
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
      imageUrl: "https://lh3.googleusercontent.com/p/AF1QipM5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5=s1360-w1360-h1020",
      publisherName: "marx_most_loyal_cadre",
      description: "Sport club nyaman dengan area cafe.",
      facilities: ["Cafe", "Parking", "Wifi"],
    ),
    Venue(
      id: "3",
      name: "Homeground Premiere - The Grand Kenjeran",
      city: "Surabaya",
      address: "The Grand Kenjeran, Surabaya, Jawa Timur",
      priceRange: "150000",
      imageUrl: "https://lh3.googleusercontent.com/p/AF1QipP5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5Q5=s1360-w1360-h1020",
      publisherName: "PadelMaster",
      description: "Main padel dengan pemandangan indah di Surabaya.",
      facilities: ["Sea View", "Locker", "Drinks"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(isPublisher ? Icons.person : Icons.person_outline),
            tooltip: "Switch User Role",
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
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black, fontFamily: 'Sans'),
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
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A1B9A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text("Search Venue", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text("Add Venue", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 32),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _venues.length,
                itemBuilder: (ctx, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: VenueCard(
                    venue: _venues[i],
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (c) => VenueDetailPage(venue: _venues[i], isPublisher: isPublisher)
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
        _searchInput("Search for a venue name"),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _searchInput("Location")),
            const SizedBox(width: 12),
            Expanded(child: _searchInput("Price Range")),
          ],
        )
      ],
    );
  }

  Widget _searchInput(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.grey)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF6A1B9A), width: 2)),
      ),
    );
  }
}