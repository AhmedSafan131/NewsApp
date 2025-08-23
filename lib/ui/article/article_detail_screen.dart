import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';

class ArticleDetailScreen extends StatelessWidget {
  final News article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: AppColors.getBackgroundColor(
            themeProvider.isDarkMode,
          ),
          appBar: AppBar(
            backgroundColor: AppColors.getAppBarColor(themeProvider.isDarkMode),
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.menu,
                color: AppColors.getIconColor(themeProvider.isDarkMode),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'NEWS APP',
              style: GoogleFonts.roboto(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Article Title
                      if (article.title != null)
                        Text(
                          article.title!,
                          style: GoogleFonts.roboto(
                            color: AppColors.getTextColor(
                              themeProvider.isDarkMode,
                            ),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                          overflow: TextOverflow.visible,
                        ),

                      const SizedBox(height: 8),

                      // Subtitle/Description
                      if (article.description != null)
                        Text(
                          article.description!,
                          style: GoogleFonts.roboto(
                            color: AppColors.greyColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                          overflow: TextOverflow.visible,
                        ),

                      const SizedBox(height: 16),

                      // Author and Date
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 16,
                        children: [
                          if (article.author != null)
                            Flexible(
                              child: Text(
                                'By ${article.author!}',
                                style: GoogleFonts.roboto(
                                  color: AppColors.getTextColor(
                                    themeProvider.isDarkMode,
                                  ),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          if (article.publishedAt != null)
                            Text(
                              _formatDate(article.publishedAt!),
                              style: GoogleFonts.roboto(
                                color: AppColors.greyColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Social Sharing Icons
                      Wrap(
                        spacing: 16,
                        runSpacing: 8,
                        children: [
                          _buildSocialIcon(
                            Icons.facebook,
                            'Facebook',
                            () => _shareToFacebook(),
                          ),
                          _buildSocialIcon(
                            Icons.flutter_dash,
                            'Twitter',
                            () => _shareToTwitter(),
                          ),
                          _buildSocialIcon(
                            Icons.email,
                            'Email',
                            () => _shareViaEmail(),
                          ),
                          _buildSocialIcon(
                            Icons.link,
                            'Share',
                            () => _shareArticle(),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Article Image
                      if (article.urlToImage != null)
                        Container(
                          width: double.infinity,
                          height: 200,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CachedNetworkImage(
                              imageUrl: article.urlToImage!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: AppColors.getCardColor(
                                  themeProvider.isDarkMode,
                                ),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.getTextColor(
                                      themeProvider.isDarkMode,
                                    ),
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: AppColors.getCardColor(
                                  themeProvider.isDarkMode,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 48,
                                    color: AppColors.greyColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 24),

                      // Article Content
                      if (article.content != null)
                        Text(
                          article.content!,
                          style: GoogleFonts.roboto(
                            color: AppColors.getTextColor(
                              themeProvider.isDarkMode,
                            ),
                            fontSize: 16,
                            height: 1.6,
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.visible,
                        ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialIcon(IconData icon, String label, VoidCallback onTap) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: onTap,
          child: Column(
            children: [
              Icon(
                icon,
                color: AppColors.getIconColor(themeProvider.isDarkMode),
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.roboto(
                  color: AppColors.getTextColor(themeProvider.isDarkMode),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _shareArticle() {
    final shareText =
        '''
${article.title ?? 'News Article'}

${article.description ?? ''}

Read more: ${article.url ?? ''}
''';
    Share.share(shareText);
  }

  void _shareToFacebook() {
    final shareText =
        '''
${article.title ?? 'News Article'}

${article.description ?? ''}

Read more: ${article.url ?? ''}
''';
    Share.share(shareText, subject: 'Check out this article!');
  }

  void _shareToTwitter() {
    final shareText =
        '''
${article.title ?? 'News Article'}

${article.description ?? ''}

Read more: ${article.url ?? ''}
''';
    Share.share(shareText, subject: 'Check out this article!');
  }

  void _shareViaEmail() {
    final shareText =
        '''
${article.title ?? 'News Article'}

${article.description ?? ''}

Read more: ${article.url ?? ''}
''';
    Share.share(shareText, subject: 'Check out this article!');
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return dateString;
    }
  }
}
