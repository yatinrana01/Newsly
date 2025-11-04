import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://newsapi.org/v2";
  final String _apiKey = "39e50fbb925542e6af4afee8c161af7c";

  Future<List<Article>> getTopHeadlines({
    String country = 'us',
    int page = 1,
    int pageSize = 20,
  }) async {
    final url = Uri.parse(
      "$baseUrl/top-headlines?country=$country&page=$page&pageSize=$pageSize&apiKey=$_apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data['status'] == 'ok') {
        final List articlesJson = data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('News API error: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load news. Status: ${response.statusCode}');
    }
  }
}

class Article {
  final String title;
  final String description;
  final String url;
  final String urlToImage;

  Article({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
    );
  }
}
