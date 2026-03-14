class Article {
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String author;
  final String source;
  final DateTime publishedAt;
  final String content;

  Article({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    this.author = '',
    this.source = '',
    required this.publishedAt,
    this.content = '',
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      author: json['author'] ?? 'Unknown',
      source: json['source']?['name'] ?? 'Unknown Source',
      publishedAt: json['publishedAt'] != null
          ? DateTime.parse(json['publishedAt'])
          : DateTime.now(),
      content: json['content'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'author': author,
      'source': {'name': source},
      'publishedAt': publishedAt.toIso8601String(),
      'content': content,
    };
  }
}
