import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../models/article.dart';
import '../themes/app_colors.dart';
import 'glassmorphic_widgets.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final int index;
  final VoidCallback onTap;

  const ArticleCard({
    Key? key,
    required this.article,
    required this.index,
    required this.onTap,
  }) : super(key: key);

  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return GlassmorphicCard(
      borderRadius: 16,
      blur: 15,
      opacity: 0.08,
      backgroundColor: AppColors.primaryText,
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Hero(
              tag: 'article_$index',
              child: Container(
                height: 180,
                width: double.infinity,
                color: AppColors.cardBackground,
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage,
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 300),
                  placeholder: (context, url) => Container(
                    color: AppColors.cardBackground,
                    child: Center(
                      child: SizedBox(
                        width: 30,
                        height: 30,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(AppColors.primaryText),
                        ),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.cardBackground,
                    child: Icon(
                      Icons.broken_image,
                      color: AppColors.secondaryText,
                      size: 50,
                    ),
                  ),
                ),
              ),
            ),
            // Content Section
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Source and Date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryAccent.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.primaryAccent.withOpacity(0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Text(
                          article.source.length > 15
                              ? article.source.substring(0, 15) + '...'
                              : article.source,
                          style: TextStyle(
                            color: AppColors.primaryAccent,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        _formatDate(article.publishedAt),
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Title
                  Text(
                    article.title,
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Description
                  Text(
                    article.description,
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  // Read More Button
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      'Read more →',
                      style: TextStyle(
                        color: AppColors.primaryAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ArticleShimmer extends StatelessWidget {
  const ArticleShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassmorphicCard(
      borderRadius: 16,
      blur: 15,
      opacity: 0.08,
      backgroundColor: AppColors.primaryText,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            height: 180,
            color: AppColors.cardBackground,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 12,
                  width: 100,
                  color: AppColors.cardBackground,
                ),
                const SizedBox(height: 8),
                Container(
                  height: 14,
                  color: AppColors.cardBackground,
                ),
                const SizedBox(height: 8),
                Container(
                  height: 14,
                  width: 200,
                  color: AppColors.cardBackground,
                ),
                const SizedBox(height: 8),
                Container(
                  height: 12,
                  width: 80,
                  color: AppColors.cardBackground,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
