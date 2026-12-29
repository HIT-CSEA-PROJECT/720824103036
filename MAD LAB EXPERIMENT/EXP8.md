# EXPERIMENT 8

## WRITE A MOBILE APPLICATION THAT MAKES USE OF RSS FEED

### AIM

To develop an **AssessFlowAI** RSS Feed Reader module in Flutter that retrieves live academic and technology news articles over HTTP, parses XML `<item>` entries using the `xml` package, and displays them in a refreshable scrollable `ListView`.

### ALGORITHM

1. Start the **AssessFlowAI** Academic RSS Feed screen.
2. Send an HTTP `GET` request to the technology/academic RSS XML feed URL.
3. Check the HTTP response status (`statusCode == 200`) to confirm successful retrieval.
4. Parse the XML document using `XmlDocument.parse(response.body)`.
5. Extract the `<title>`, `<link>`, and `<description>` elements for each `<item>`.
6. Populate the article list state and dismiss the loading indicator.
7. Render the feed articles inside a scrollable `ListView.builder` with pull-to-refresh support.
8. Display an error message if network or XML parsing fails.
9. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `http`, `xml` packages
- Internet connection

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

void main() => runApp(const AssessFlowRssApp());

class AssessFlowRssApp extends StatelessWidget {
  const AssessFlowRssApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Academic RSS Reader',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF1D4ED8), useMaterial3: true),
        home: const RssFeedPage(),
      );
}

class RssArticle {
  const RssArticle({
    required this.title,
    required this.description,
    required this.link,
  });

  final String title;
  final String description;
  final String link;
}

class RssFeedPage extends StatefulWidget {
  const RssFeedPage({super.key});

  @override
  State<RssFeedPage> createState() => _RssFeedPageState();
}

class _RssFeedPageState extends State<RssFeedPage> {
  static const String _feedUrl = 'https://feeds.bbci.co.uk/news/technology/rss.xml';
  List<RssArticle> articles = const [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchFeed();
  }

  Future<void> fetchFeed() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final res = await http.get(Uri.parse(_feedUrl));
      if (res.statusCode != 200) {
        throw Exception('HTTP ${res.statusCode}');
      }
      final doc = XmlDocument.parse(res.body);
      final items = doc.findAllElements('item').take(15).map((item) {
        return RssArticle(
          title: item.findElements('title').firstOrNull?.innerText.trim() ?? 'Untitled',
          description: item.findElements('description').firstOrNull?.innerText.trim() ?? '',
          link: item.findElements('link').firstOrNull?.innerText.trim() ?? '',
        );
      }).toList();

      if (!mounted) return;
      setState(() {
        articles = items;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        error = 'Unable to load RSS feed: $e';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Academic RSS Feed'),
          actions: [
            IconButton(onPressed: fetchFeed, icon: const Icon(Icons.refresh_rounded)),
          ],
        ),
        body: loading
            ? const Center(child: CircularProgressIndicator())
            : error != null
                ? Center(child: Text(error!))
                : RefreshIndicator(
                    onRefresh: fetchFeed,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        final item = articles[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: const Icon(Icons.rss_feed_rounded, color: Colors.deepOrange),
                            title: Text(item.title),
                            subtitle: Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                          ),
                        );
                      },
                    ),
                  ),
      );
}
```

### EXECUTION COMMAND

```bash
flutter pub add http xml
flutter pub get
flutter run
```

### OUTPUT

<p align="center">
  <img src="image-8.png" alt="AssessFlowAI Academic RSS Reader Output" width="300" />
</p>

- Fetches RSS XML data over HTTP, parses article `<title>` and `<description>` tags, and displays them in a scrollable Material 3 card list with refresh support.

### RESULT

Thus, an RSS Feed Reader module using `http` and `xml` packages was successfully developed and integrated for **AssessFlowAI**.
