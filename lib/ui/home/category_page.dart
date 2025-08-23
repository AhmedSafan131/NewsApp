import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_app/ui/home/home_screen.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:news_app/utils/app_theme_provider.dart';

class CategoryPage extends StatelessWidget {
  CategoryPage({super.key});

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'General',
      'color': Colors.blue,
      'image': 'assets/images/Frame 10.png',
    },
    {
      'name': 'Business',
      'color': Colors.green,
      'image': 'assets/images/Frame 11.png',
    },
    {
      'name': 'Technology',
      'color': Colors.orange,
      'image': 'assets/images/Frame 12.png',
    },
    {
      'name': 'Sports',
      'color': Colors.red,
      'image': 'assets/images/Frame 13.png',
    },
    {
      'name': 'Entertainment',
      'color': Colors.purple,
      'image': 'assets/images/Frame 14.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: AppColors.getBackgroundColor(
            themeProvider.isDarkMode,
          ),
          appBar: AppBar(
            title: Text(
              'Categories',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            backgroundColor: AppColors.getAppBarColor(themeProvider.isDarkMode),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting Section
                Text(
                  'Good Morning',
                  style: TextStyle(
                    color: AppColors.getTextColor(themeProvider.isDarkMode),
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Here is Some News For You',
                  style: TextStyle(
                    color: AppColors.getTextColor(themeProvider.isDarkMode),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),

                // Categories Grid
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          childAspectRatio: 2.5,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return CategoryCard(
                        category: categories[index],
                        isDarkMode: themeProvider.isDarkMode,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Map<String, dynamic> category;
  final bool isDarkMode;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.greyColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            category['image'],
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: BoxDecoration(
                  color: category['color'],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _getCategoryIcon(category['name']),
                        color: AppColors.whiteColor,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        category['name'],
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'general':
        return Icons.public;
      case 'business':
        return Icons.business;
      case 'technology':
        return Icons.computer;
      case 'sports':
        return Icons.sports_soccer;
      case 'entertainment':
        return Icons.movie;
      default:
        return Icons.article;
    }
  }
}
