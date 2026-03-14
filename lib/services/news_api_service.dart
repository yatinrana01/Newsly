import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/article.dart';

class NewsApiService {
  final String baseUrl = "https://newsapi.org/v2";
  late String _apiKey;

  NewsApiService() {
    _apiKey = dotenv.env['NEWS_API_KEY'] ?? '';
    if (_apiKey.isEmpty) {
      throw Exception('NEWS_API_KEY not found in .env file');
    }
  }

  Future<List<Article>> getTopHeadlines({
    String country = 'in',
    int page = 1,
    int pageSize = 20,
    String? category,
    String? searchQuery,
  }) async {
    try {
      String url =
          "$baseUrl/top-headlines?country=$country&page=$page&pageSize=$pageSize&apiKey=$_apiKey";

      if (category != null && category.isNotEmpty) {
        url = "$baseUrl/top-headlines?country=$country&category=$category&page=$page&pageSize=$pageSize&apiKey=$_apiKey";
      }

      final response = await http.get(Uri.parse(url)).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Request timeout. Check your internet connection.');
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        if (data['status'] == 'ok') {
          final List articlesJson = data['articles'] ?? [];
          return articlesJson
              .map((json) => Article.fromJson(json))
              .where((article) => article.urlToImage.trim().isNotEmpty)
              .toList();
        } else {
          throw Exception('API Error: ${data['message']}');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API Key. Check your .env file.');
      } else if (response.statusCode == 429) {
        throw Exception('Rate limit exceeded. Try again later.');
      } else {
        throw Exception(
            'Failed to load news. Status: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Article>> searchArticles({
    required String query,
    int page = 1,
    int pageSize = 20,
    String sortBy = 'publishedAt',
  }) async {
    try {
      final url = Uri.parse(
        "$baseUrl/everything?q=$query&page=$page&pageSize=$pageSize&sortBy=$sortBy&apiKey=$_apiKey",
      );

      final response = await http.get(url).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Request timeout. Check your internet connection.');
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        if (data['status'] == 'ok') {
          final List articlesJson = data['articles'] ?? [];
          return articlesJson
              .map((json) => Article.fromJson(json))
              .where((article) => article.urlToImage.trim().isNotEmpty)
              .toList();
        } else {
          throw Exception('API Error: ${data['message']}');
        }
      } else {
        throw Exception('Failed to search articles. Status: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
