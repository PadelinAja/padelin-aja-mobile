import 'package:flutter/material.dart';
import 'package:padelinaja_mobile/models/models.dart';

const Color kPrimaryPurple = Color(0xFF6A1B9A);
const Color kAccentYellow = Color(0xFFFFD700);

ImageProvider _getEventImage(String? url) {
  if (url != null && url.isNotEmpty) {
    return NetworkImage(url);
  }
  return const NetworkImage(
      "https://placehold.co/600x400/EEE/31343C?text=No+Image");
}

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onTap;
  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image(
                  image: _getEventImage(event.imageUrl),
                  fit: BoxFit.cover,
                  errorBuilder: (c, o, s) => Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image)),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                              color: Colors.purple[50],
                              borderRadius: BorderRadius.circular(4)),
                          child: Text(event.type,
                              style: const TextStyle(
                                  fontSize: 10, color: kPrimaryPurple)),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _iconText(Icons.calendar_today,
                            dateFormatter.format(event.date)),
                        const SizedBox(height: 4),
                        _iconText(Icons.location_on,
                            "${event.venue.name}, ${event.venue.city}"),
                        const SizedBox(height: 6),
                        Text(currencyFormatter.format(event.price),
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: kPrimaryPurple)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 12, color: Colors.grey),
        const SizedBox(width: 4),
        Expanded(
            child: Text(text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.grey))),
      ],
    );
  }
}

class EventDetailDialog extends StatelessWidget {
  final Event event;
  const EventDetailDialog({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
                radius: 40,
                backgroundImage:
                    _getEventImage(event.imageUrl)
                ),
            const SizedBox(height: 10),
            Text(event.name,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(event.type, style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 10),
            Text(currencyFormatter.format(event.price),
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryPurple)),
            const Divider(height: 20),
            _detailRow(
                Icons.calendar_month, "Date", dateFormatter.format(event.date)),
            const SizedBox(height: 10),
            _detailRow(Icons.location_city, "Venue", event.venue.name),
            const SizedBox(height: 10),
            _detailRow(Icons.map, "Address", event.venue.address),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: kAccentYellow,
                  foregroundColor: Colors.black),
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: kPrimaryPurple),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 14)),
        ]))
      ],
    );
  }
}