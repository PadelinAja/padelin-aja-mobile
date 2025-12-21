Padel Blog Module
==================

Integration notes for the Blog feature:

- Add the provided logo image to `assets/images/padelin_logo.png`.
- Run `flutter pub get` to install the `http` dependency.
- Use the `BlogService` with your backend base URL and pass it to `BlogListScreen`.

Example (in `main.dart`):

```dart
import 'package:flutter/material.dart';
import 'theme/padel_theme.dart';
import 'features/blog/blog_module.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final service = BlogService(baseUrl: 'https://your-api.example.com');

    return MaterialApp(
      title: 'Padelin Aja',
      theme: PadelTheme.light(),
      home: BlogListScreen(service: service),
    );
  }
}
```

API expectations:
- GET `{baseUrl}/api/articles/` returns a JSON array of article objects with keys: `title`, `content`, `category`, `author`, `date` (ISO string preferred).
