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
}