import 'package:intl/intl.dart';

List<Venue> existingVenues = [
  Venue(
      id: '1',
      name: 'Fullbelly Sports',
      city: 'Bogor',
      address: 'Jl. Kaum Sari No.1, Bogor'),
  Venue(
      id: '2',
      name: 'Padel Pro Jakarta',
      city: 'Jakarta',
      address: 'Jl. Sudirman Kav 50, Jakarta'),
  Venue(
      id: '3',
      name: 'Bandung Smash Court',
      city: 'Bandung',
      address: 'Jl. Riau No. 12, Bandung'),
];

class Venue {
  final String id;
  final String name;
  final String city;
  final String address;

  Venue(
      {required this.id,
      required this.name,
      required this.city,
      required this.address});
}

class Event {
  final String id;
  final String name;
  final String type;
  final DateTime date;
  final Venue venue;
  final int price;
  final String? imageUrl;

  Event({
    required this.id,
    required this.name,
    required this.type,
    required this.date,
    required this.venue,
    required this.price,
    this.imageUrl,
  });
}

final currencyFormatter =
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
final dateFormatter = DateFormat('dd MMM yyyy, HH:mm');
