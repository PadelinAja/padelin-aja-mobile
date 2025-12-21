class Article {
  final String title;
  final String content;
  final String category;
  final String author;
  final DateTime date;
  final String? imageUrl;

  Article({
    required this.title,
    required this.content,
    required this.category,
    required this.author,
    required this.date,
    this.imageUrl,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    DateTime parsedDate;
    final dateValue = json['date'];
    if (dateValue is int) {
      parsedDate = DateTime.fromMillisecondsSinceEpoch(dateValue);
    } else if (dateValue is String) {
      parsedDate = DateTime.tryParse(dateValue) ?? DateTime.now();
    } else {
      parsedDate = DateTime.now();
    }

    return Article(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      category: json['category'] as String? ?? '',
      author: json['author'] as String? ?? '',
      date: parsedDate,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  // ADDED THIS METHOD TO FIX THE COMPILER ERROR
  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'category': category,
        'author': author,
        'date': date.toIso8601String(),
        'imageUrl': imageUrl,
      };
}

class Venue {
  final String id;
  final String name;
  final String city;
  final String address;
  final String description; // ADD THIS
  final String priceRange;
  final String imageUrl;
  final List<String> facilities;
  final List<Review> reviews;
  final String publisherName;

  Venue({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.description, // ADD THIS
    required this.priceRange,
    required this.imageUrl,
    required this.facilities,
    this.reviews = const [],
    required this.publisherName,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '', // ADD THIS
      priceRange: json['price_range'] ?? '0',
      imageUrl: json['image_url'] ?? '',
      publisherName: json['publisher_name'] ?? '',
      facilities: List<String>.from(json['facilities'] ?? []),
      reviews: (json['reviews'] as List? ?? [])
          .map((r) => Review.fromJson(r))
          .toList(),
    );
  }
}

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
        : Venue(
            id: "0", 
            name: "Unknown", 
            city: "Unknown", 
            address: "-", 
            description: "", // FIXED: Now matches the constructor
            priceRange: "0", 
            imageUrl: "", 
            publisherName: "", 
            facilities: [],
            reviews: [], // Make sure to add this as well
          ),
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