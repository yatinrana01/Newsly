import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import '../models/article.dart';
import '../widgets/glassmorphic_widgets.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;
  final String tag;

  const ArticleDetailScreen({
    super.key,
    required this.article,
    required this.tag,
  });

  void _launchURL(BuildContext context) async {
    final uri = Uri.parse(article.url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the article.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error opening article.')),
      );
    }
  }

  void _shareArticle() {
    Share.share(
      '${article.title}\n\n${article.description}\n\nRead more: ${article.url}',
      subject: 'Check out this news: ${article.title}',
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMMM dd, yyyy • hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = article.urlToImage.isNotEmpty
        ? article.urlToImage
        : "https://via.placeholder.com/600x300?text=No+Image";

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.7),
        elevation: 0,
        leading: GlassmorphicCard(
          borderRadius: 8,
          blur: 10,
          opacity: 0.15,
          backgroundColor: Colors.white,
          padding: EdgeInsets.zero,
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
        ),
        actions: [
          GlassmorphicCard(
            borderRadius: 8,
            blur: 10,
            opacity: 0.15,
            backgroundColor: Colors.white,
            padding: EdgeInsets.zero,
            onTap: _shareArticle,
            child: const Icon(
              Icons.share_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Hero(
              tag: tag,
              child: Container(
                height: 300,
                width: double.infinity,
                color: Colors.grey[900],
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[800],
                    child: const Center(
                      child: CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[800],
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.white,
                      size: 80,
                    ),
                  ),
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Source and Date
                  GlassmorphicCard(
                    borderRadius: 12,
                    blur: 15,
                    opacity: 0.08,
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.source,
                          style: const TextStyle(
                            color: Colors.lightBlueAccent,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatDate(article.publishedAt),
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                        if (article.author.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            'By ${article.author}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Title
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Description
                  Text(
                    article.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white87,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Content
                  if (article.content.isNotEmpty)
                    GlassmorphicCard(
                      borderRadius: 12,
                      blur: 15,
                      opacity: 0.08,
                      backgroundColor: Colors.white,
                      child: Text(
                        article.content,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.white70,
                          height: 1.6,
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  // Read Full Article Button
                  SizedBox(
                    width: double.infinity,
                    child: GlassmorphicCard(
                      borderRadius: 12,
                      blur: 15,
                      opacity: 0.2,
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      onTap: () => _launchURL(context),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.open_in_browser, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            'Read Full Article',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
