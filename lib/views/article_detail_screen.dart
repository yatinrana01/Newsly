import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';

import '../models/article.dart';
import '../themes/app_colors.dart';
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
      backgroundColor: AppColors.scaffoldBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primaryText,
            size: 18,
          ),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.share_rounded,
              color: AppColors.primaryText,
              size: 20,
            ),
            onPressed: _shareArticle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HERO IMAGE
            Hero(
              tag: tag,
              child: Container(
                height: 300,
                width: double.infinity,
                color: AppColors.cardBackground,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.cardBackground,
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primaryText,
                        ),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.cardBackground,
                    child: Icon(
                      Icons.broken_image,
                      color: AppColors.primaryText,
                      size: 80,
                    ),
                  ),
                ),
              ),
            ),

            /// CONTENT
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// SOURCE + DATE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              article.source,
                              style: TextStyle(
                                color: AppColors.primaryAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),

                            Text(
                              _formatDate(article.publishedAt),
                              style: TextStyle(
                                color: AppColors.secondaryText,
                                fontSize: 12,
                              ),
                            ),

                            if (article.author.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                'By ${article.author}',
                                style: TextStyle(
                                  color: AppColors.secondaryText,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// TITLE
                  Text(
                    article.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryText,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// DESCRIPTION
                  Text(
                    article.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.primaryText,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// CONTENT
                  if (article.content.isNotEmpty)
                    GlassmorphicCard(
                      borderRadius: 12,
                      blur: 15,
                      opacity: 0.08,
                      backgroundColor: AppColors.primaryText,
                      child: Text(
                        article.content,
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.secondaryText,
                          height: 1.6,
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),

                  /// READ FULL ARTICLE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: GlassmorphicCard(
                      borderRadius: 12,
                      blur: 15,
                      opacity: 0.2,
                      backgroundColor: AppColors.primaryAccent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      onTap: () => _launchURL(context),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.open_in_browser,
                            color: AppColors.scaffoldBackground,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Read Full Article',
                            style: TextStyle(
                              color: AppColors.scaffoldBackground,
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
