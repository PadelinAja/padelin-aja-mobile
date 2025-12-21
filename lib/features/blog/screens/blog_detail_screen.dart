import 'package:flutter/material.dart';

import '../../../theme/padel_theme.dart';
import '../models/models.dart';
import '../widgets/left_drawer.dart';

class BlogDetailScreen extends StatelessWidget {
  final Article article;

  const BlogDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const LeftDrawer(),
      appBar: AppBar(
        title: Text(article.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        backgroundColor: PadelTheme.accentPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.imageUrl != null && article.imageUrl!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image(
                  image: NetworkImage(article.imageUrl!),
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (c, o, s) => Container(color: Colors.grey[300], height: 200, child: const Icon(Icons.broken_image)),
                ),
              ),
            if (article.imageUrl != null && article.imageUrl!.isNotEmpty) const SizedBox(height: 12),
            Text(article.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(label: Text(article.category)),
                const SizedBox(width: 8),
                Text('By ${article.author}', style: Theme.of(context).textTheme.bodySmall),
                const Spacer(),
                Text(article.date.toLocal().toIso8601String().split('T').first,
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 16),
            Text(article.content, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
