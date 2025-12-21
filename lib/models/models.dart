//DUMMY CLASS
class Venue {
  final String? id;
  final String name;
  final String city;
  final String address;

  Venue({
    this.id,
    required this.name,
    required this.city,
    required this.address,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      id: json['id']?.toString(), 
      name: json['name'] ?? "Unknown Venue",
      city: (json['city'] ?? "Unknown City").toString().trim(), 
      address: json['address'] ?? "-",
    );
  }
}

//REAL CLASS
class Event {
  final String id;
  final String name;
  final DateTime date;
  final int price;
  final String type;
  final String imageUrl;
  final bool isOwner;
  final Venue venue;

  Event({
    required this.id,
    required this.name,
    required this.date,
    required this.price,
    required this.type,
    required this.imageUrl,
    required this.isOwner,
    required this.venue,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id']?.toString() ?? "0",
      name: json['name'] ?? "No Name",
      date: json['date'] != null 
          ? DateTime.tryParse(json['date'].toString()) ?? DateTime.now() 
          : DateTime.now(),
      price: int.tryParse(json['price'].toString()) ?? 0,
      type: json['type'] ?? "Fun Match",
      imageUrl: json['image_url'] ?? "",
      isOwner: json['is_owner'] ?? false, 
      venue: json['venue'] != null 
          ? Venue.fromJson(json['venue']) 
          : Venue(name: "Unknown", city: "Unknown", address: "-"),
    );
  }
}