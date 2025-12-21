import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import '../screens/edit_event_page.dart';
import '../screens/venue_detail.dart';

final dateFormatter = DateFormat("dd MMM yyyy, HH:mm");
final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
const Color kPrimaryPurple = Color(0xFF6A1B9A);

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onTap;

  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), 
              blurRadius: 10, 
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: event.imageUrl.isNotEmpty
                    ? Image.network(
                        event.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, _, __) => Container(
                          color: Colors.grey[200], 
                          child: const Icon(Icons.broken_image, color: Colors.grey),
                        ),
                      )
                    : Container(
                        color: kPrimaryPurple.withOpacity(0.1),
                        child: const Center(
                          child: Icon(Icons.sports_tennis, size: 40, color: kPrimaryPurple),
                        ),
                      ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      event.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      dateFormatter.format(event.date), 
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    Text(
                      currencyFormatter.format(event.price),
                      style: const TextStyle(fontWeight: FontWeight.bold, color: kPrimaryPurple),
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
}

class EventDetailDialog extends StatelessWidget {
  final Event event;
  final VoidCallback onRefresh;

  const EventDetailDialog({super.key, required this.event, required this.onRefresh});

  Future<void> _deleteEvent(BuildContext context) async {
    final confirm = await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Event"),
        content: const Text("Are you sure? This cannot be undone."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("Cancel")),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    final url = Uri.parse('http://127.0.0.1:8000/delete-event-flutter/${event.id}/');
    final response = await http.post(url);

    if (!context.mounted) return;

    if (response.statusCode == 200) {
      Navigator.pop(context);
      onRefresh();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Event deleted!")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Failed to delete (Permission denied?)")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(event.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 10),
            _row(Icons.calendar_today, dateFormatter.format(event.date)),
            const SizedBox(height: 8),
            _row(Icons.attach_money, currencyFormatter.format(event.price)),
            const SizedBox(height: 8),
            _row(Icons.location_on, "${event.venue.name}, ${event.venue.city}"),
            const SizedBox(height: 8),
            _row(Icons.category, event.type),
            const SizedBox(height: 20),
            if (event.isOwner) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    icon: const Icon(Icons.edit, size: 16, color: Colors.white),
                    label: const Text("Edit", style: TextStyle(color: Colors.white)),
                    onPressed: () async {
                      final result = await Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => EditEventPage(event: event)),
                      );
                      
                      if (!context.mounted) return;

                      if (result == true) {
                        Navigator.pop(context);
                        onRefresh();
                      }
                    },
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    icon: const Icon(Icons.delete, size: 16, color: Colors.white),
                    label: const Text("Delete", style: TextStyle(color: Colors.white)),
                    onPressed: () => _deleteEvent(context),
                  ),
                ],
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VenueDetailPage(
                          venue: event.venue,
                          isPublisher: false, // FIXED: Added required parameter
                        ),
                      ),
                    );
                  },
                  child: const Text("Check Venue detail here!",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close", style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(children: [
      Icon(icon, size: 18, color: Colors.grey[600]),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: const TextStyle(fontSize: 14)))
    ]);
  }
}