import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_theme_provider.dart';
import 'package:news_app/ui/article/article_detail_screen.dart';

class NewsItem extends StatelessWidget {
  final News news;

  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ArticleDetailScreen(article: news),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.all(8.0),
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColors.getCardColor(themeProvider.isDarkMode),
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: [
                BoxShadow(
                  color: AppColors.greyColor.withOpacity(0.1),
                  blurRadius: 8.0,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // News Image
                if (news.urlToImage != null && news.urlToImage!.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: CachedNetworkImage(
                      imageUrl: news.urlToImage!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 200,
                        width: double.infinity,
                        color: AppColors.greyColor.withOpacity(0.3),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.getTextColor(
                              themeProvider.isDarkMode,
                            ),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 200,
                        width: double.infinity,
                        color: AppColors.greyColor.withOpacity(0.3),
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: AppColors.greyColor,
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                // News Title
                Text(
                  news.title ?? 'No Title',
                  style: TextStyle(
                    color: AppColors.getTextColor(themeProvider.isDarkMode),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                // News Description
                if (news.description != null && news.description!.isNotEmpty)
                  Text(
                    news.description!,
                    style: TextStyle(
                      color: AppColors.getTextColor(themeProvider.isDarkMode),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                const SizedBox(height: 12),

                // News Meta Information
                Row(
                  children: [
                    // Source Name
                    if (news.source?.name != null)
                      Expanded(
                        child: Text(
                          news.source!.name!,
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                    const SizedBox(width: 8),

                    // Published Date
                    if (news.publishedAt != null)
                      Text(
                        _formatDate(news.publishedAt!),
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}
