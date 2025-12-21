import 'package:flutter/material.dart';

import '../../../theme/padel_theme.dart';
import '../models/models.dart';
import '../services/blog_service.dart';
import '../widgets/article_card.dart';
import 'add_blog_page.dart';
import '../widgets/left_drawer.dart';

const Color kBGGrey = Color(0xFFF7F7F9);

class BlogListScreen extends StatefulWidget {
  final BlogService service;

  const BlogListScreen({super.key, required this.service});

  @override
  State<BlogListScreen> createState() => _BlogListScreenState();
}

class _BlogListScreenState extends State<BlogListScreen> {
  List<Article> articles = [];
  bool _loading = true;
  String? _error;

  String _searchQuery = "";
  String? _filterCategory;
  String? _filterAuthor;

  List<String> get availableCategories =>
      articles.map((a) => a.category).toSet().toList();

  List<String> get availableAuthors =>
      articles.map((a) => a.author).toSet().toList();

  List<Article> get filteredArticles {
    return articles.where((article) {
      final matchesSearch = article.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _filterCategory == null || article.category == _filterCategory;
      final matchesAuthor = _filterAuthor == null || article.author == _filterAuthor;
      return matchesSearch && matchesCategory && matchesAuthor;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _fetchArticles();
  }

  Future<void> _fetchArticles() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await widget.service.fetchArticles();
      setState(() => articles = list);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: kBGGrey,
      drawer: const LeftDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('PadelinAja', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: PadelTheme.accentYellow,
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (c) => AddBlogPage(service: widget.service)));
          if (!mounted) return;
          if (result != null && result is Article) setState(() => articles.add(result));
        },
        label: const Text('Add Blog', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.add, color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
                text: TextSpan(
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
                    children: <TextSpan>[
                  const TextSpan(text: 'READ OUR LATEST '),
                  TextSpan(text: 'BLOGS', style: TextStyle(color: PadelTheme.accentPurple))
                ])),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                Container(
                  width: screenWidth > 600 ? 300 : double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                  child: TextField(
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: const InputDecoration(
                          hintText: 'Search Title...', icon: Icon(Icons.search, color: Colors.grey), border: InputBorder.none)),
                ),
                _buildFilterDropdown(
                    hint: 'Category', value: _filterCategory, items: availableCategories, onChanged: (val) => setState(() => _filterCategory = val)),
                _buildFilterDropdown(
                    hint: 'Author', value: _filterAuthor, items: availableAuthors, onChanged: (val) => setState(() => _filterAuthor = val)),
                if (_filterCategory != null || _filterAuthor != null || _searchQuery.isNotEmpty)
                  IconButton(icon: Icon(Icons.refresh, color: PadelTheme.accentPurple), onPressed: () => setState(() {
                        _searchQuery = '';
                        _filterCategory = null;
                        _filterAuthor = null;
                      }))
              ],
            ),
            const SizedBox(height: 32),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_error != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Error: $_error'),
                      const SizedBox(height: 12),
                      ElevatedButton(onPressed: _fetchArticles, child: const Text('Retry'))
                    ],
                  ),
                ),
              )
            else if (filteredArticles.isEmpty)
              _buildEmptyState()
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300, childAspectRatio: 0.75, crossAxisSpacing: 20, mainAxisSpacing: 20),
                itemCount: filteredArticles.length,
                itemBuilder: (context, index) => ArticleCard(article: filteredArticles[index]),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
        child: Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: Column(children: [
              Icon(Icons.menu_book, size: 80, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(articles.isEmpty ? 'No articles found.' : 'No articles match your filter.', style: TextStyle(fontSize: 18, color: Colors.grey[600]))
            ])));
  }

  Widget _buildFilterDropdown({required String hint, required String? value, required List<String> items, required Function(String?) onChanged}) {
    return Container(
        width: 140,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
        child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
                value: value,
                hint: Text(hint, style: const TextStyle(fontSize: 14)),
                isExpanded: true,
                items: items.isEmpty
                    ? null
                    : items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13)))).toList(),
                onChanged: onChanged,
                disabledHint: const Text('None'))));
  }
}
