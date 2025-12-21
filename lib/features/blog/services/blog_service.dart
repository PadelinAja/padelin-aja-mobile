import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/models.dart';

class BlogService {
  final String baseUrl;

  BlogService({required this.baseUrl});

  /// Fetches articles. Currently returns mock data for UI development.
  Future<List<Article>> fetchArticles() async {
    // If baseUrl is empty, fall back to mock data for local UI testing
    if (baseUrl.isEmpty) {
      await Future.delayed(const Duration(milliseconds: 800));
      final List<Map<String, dynamic>> mockJson = [
        {
          'title': 'Mastering the Padel Serve',
          'content': 'The serve is the most important shot to start the point...',
          'category': 'Technique',
          'author': 'Coach Juan',
          'date': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
        },
        {
          'title': 'Top 5 Courts in Helsinki',
          'content': 'Looking for a place to play? Here are the best-rated courts...',
          'category': 'Lifestyle',
          'author': 'Padelin Aja Team',
          'date': DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
        },
        {
          'title': 'Choosing Your First Racket',
          'content': 'Round, Diamond, or Teardrop? We break down the differences...',
          'category': 'Gear',
          'author': 'Sarah Smith',
          'date': DateTime.now().subtract(const Duration(days: 7)).toIso8601String(),
        },
      ];
      return mockJson.map((json) => Article.fromJson(json)).toList();
    }

    final uri = Uri.parse('$baseUrl/api/articles/');
    final resp = await http.get(uri, headers: {'Accept': 'application/json'});
    if (resp.statusCode == 200) {
      final List<dynamic> decoded = json.decode(resp.body);
      return decoded.map((e) => Article.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to load articles (${resp.statusCode})');
    }

    /* --- REAL DATABASE LOGIC (Use this later) ---
    final uri = Uri.parse('$baseUrl/api/articles/');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> decoded = json.decode(response.body);
      return decoded.map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load articles');
    }
    */
  }
  
  /// Creates an article on the server and returns the created resource.
  Future<Article> createArticle(Article article) async {
    if (baseUrl.isEmpty) {
      // For local testing without a backend, simulate creation
      await Future.delayed(const Duration(milliseconds: 600));
      return article;
    }

    final uri = Uri.parse('$baseUrl/api/articles/');
    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: json.encode(article.toJson()),
    );

    if (resp.statusCode == 201 || resp.statusCode == 200) {
      return Article.fromJson(json.decode(resp.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to create article (${resp.statusCode})');
    }
  }

}