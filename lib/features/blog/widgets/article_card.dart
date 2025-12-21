import 'package:flutter/material.dart';

import '../../../theme/padel_theme.dart';
import '../models/models.dart';
import '../screens/blog_detail_screen.dart';

ImageProvider _placeholderImage() => const NetworkImage('https://placehold.co/600x360/EEE/31343C?text=Padel+Blog');

ImageProvider _getArticleImage(String? url) {
  if (url != null && url.isNotEmpty) return NetworkImage(url);
  return _placeholderImage();
}

class ArticleCard extends StatelessWidget {
  final Article article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => BlogDetailScreen(article: article))),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image area
            SizedBox(
              height: 140,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image(
                  image: _getArticleImage(article.imageUrl),
                  fit: BoxFit.cover,
                  errorBuilder: (c, o, s) => Container(color: Colors.grey[300], child: const Icon(Icons.broken_image)),
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(child: Text(article.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                    const SizedBox(width: 8),
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: PadelTheme.accentYellow, shape: BoxShape.circle))
                  ]),
                  const SizedBox(height: 8),
                  Text(article.content, maxLines: 3, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  Row(children: [
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.purple[50], borderRadius: BorderRadius.circular(6)), child: Text(article.category, style: const TextStyle(color: Color(0xFF6A1B9A), fontSize: 12))),
                    const Spacer(),
                    Text('By ${article.author}', style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(width: 12),
                    Text(article.date.toLocal().toIso8601String().split('T').first, style: Theme.of(context).textTheme.bodySmall),
                  ])
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
