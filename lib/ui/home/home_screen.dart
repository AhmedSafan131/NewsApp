import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_app/ui/home/category_details/category_details.dart';
import 'package:news_app/ui/search/search_screen.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:news_app/utils/app_theme_provider.dart';
import 'package:news_app/utils/app_language_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            leading: Builder(
              builder: (context) => IconButton(
                icon: Icon(
                  Icons.menu,
                  color: AppColors.getIconColor(themeProvider.isDarkMode),
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
            title: Text(
              'General',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            backgroundColor: AppColors.getAppBarColor(themeProvider.isDarkMode),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.search,
                  color: AppColors.getIconColor(themeProvider.isDarkMode),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          drawer: Consumer2<AppThemeProvider, AppLanguageProvider>(
            builder: (context, themeProvider, languageProvider, child) {
              return Drawer(
                child: Column(
                  children: [
                    // Header
                    Container(
                      width: double.infinity,
                      height: 120,
                      color: AppColors.getSurfaceColor(
                        themeProvider.isDarkMode,
                      ),
                      child: Center(
                        child: Text(
                          'News App',
                          style: TextStyle(
                            color: AppColors.getTextColor(
                              themeProvider.isDarkMode,
                            ),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    // Navigation Items
                    ListTile(
                      leading: Icon(
                        Icons.home,
                        color: AppColors.getIconColor(themeProvider.isDarkMode),
                      ),
                      title: Text(
                        'Go To Home',
                        style: TextStyle(
                          color: AppColors.getTextColor(
                            themeProvider.isDarkMode,
                          ),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Navigate to home
                      },
                    ),

                    Divider(
                      color: AppColors.getDividerColor(
                        themeProvider.isDarkMode,
                      ),
                    ),

                    // Settings Section
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Settings',
                            style: TextStyle(
                              color: AppColors.getTextColor(
                                themeProvider.isDarkMode,
                              ),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Theme Selection
                          Row(
                            children: [
                              Icon(
                                Icons.palette,
                                color: AppColors.getIconColor(
                                  themeProvider.isDarkMode,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Theme',
                                style: TextStyle(
                                  color: AppColors.getTextColor(
                                    themeProvider.isDarkMode,
                                  ),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.greyColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButton<String>(
                              value: themeProvider.isDarkMode
                                  ? 'Dark'
                                  : 'Light',
                              isExpanded: true,
                              underline: Container(),
                              items: ['Dark', 'Light'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: TextStyle(
                                      color: AppColors.getTextColor(
                                        themeProvider.isDarkMode,
                                      ),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue == 'Dark') {
                                  themeProvider.setTheme(ThemeMode.dark);
                                } else {
                                  themeProvider.setTheme(ThemeMode.light);
                                }
                              },
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Language Selection
                          Row(
                            children: [
                              Icon(
                                Icons.language,
                                color: AppColors.getIconColor(
                                  themeProvider.isDarkMode,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Language',
                                style: TextStyle(
                                  color: AppColors.getTextColor(
                                    themeProvider.isDarkMode,
                                  ),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.greyColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButton<String>(
                              value: languageProvider.isEnglish
                                  ? 'English'
                                  : 'Arabic',
                              isExpanded: true,
                              underline: Container(),
                              items: ['English', 'Arabic'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: TextStyle(
                                      color: AppColors.getTextColor(
                                        themeProvider.isDarkMode,
                                      ),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue == 'English') {
                                  languageProvider.setEnglish();
                                } else {
                                  languageProvider.setArabic();
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          body: CategoryDetails(),
        );
      },
    );
  }
}
