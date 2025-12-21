class Venue {
  final String id;
  final String name;
  final String city;
  final String address;
  final String priceRange;
  final String imageUrl;
  final String publisherName;
  final String description;
  final List<String> facilities;

  Venue({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.priceRange,
    required this.imageUrl,
    required this.publisherName,
    required this.description,
    required this.facilities,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    var fields = json['fields'];
    return Venue(
      id: json['pk'].toString(),
      name: fields['name'] ?? "",
      city: fields['city'] ?? "",
      address: fields['address'] ?? "",
      priceRange: fields['price_range'] ?? "0",
      imageUrl: fields['image_url'] ?? "",
      publisherName: fields['user'].toString(),
      description: fields['description'] ?? "",
      facilities: (fields['facilities'] as String? ?? "").split(','),
    );
  }
}

class Review {
  final String anonymousName;
  final int score;
  final String comment;
  final DateTime createdAt;

  Review({
    required this.anonymousName,
    required this.score,
    required this.comment,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      anonymousName: json['anonymous_name'] ?? "Anonymous",
      score: json['score'] ?? 0,
      comment: json['comment'] ?? "",
      createdAt: DateTime.tryParse(json['created_at']) ?? DateTime.now(), 
    );
  }
}