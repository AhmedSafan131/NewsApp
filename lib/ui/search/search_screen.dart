import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_theme_provider.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/ui/home/category_details/news/news_item.dart';
import 'package:news_app/utils/search_history.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<News> _searchResults = [];
  List<String> _searchHistory = [];
  bool _isLoading = false;
  bool _hasSearched = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadSearchHistory();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadSearchHistory() async {
    final history = await SearchHistory.getSearchHistory();
    setState(() {
      _searchHistory = history;
    });
  }

  Future<void> _performSearch(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _hasSearched = false;
        _errorMessage = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // Search in all sources by using a general search
      final newsResponse = await ApiManger.searchNews(query);

      setState(() {
        _isLoading = false;
        _hasSearched = true;

        if (newsResponse != null && newsResponse.articles != null) {
          _searchResults = newsResponse.articles!;
        } else {
          _searchResults = [];
          _errorMessage = 'No results found for "$query"';
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasSearched = true;
        _errorMessage = 'Error searching for news. Please try again.';
      });
    }
  }

  void _onSearchSubmitted(String query) async {
    await SearchHistory.addSearchTerm(query);
    await _loadSearchHistory();
    _performSearch(query);
  }

  void _onSearchChanged(String query) {
    // Debounce search - only search after user stops typing for 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchController.text == query) {
        _performSearch(query);
      }
    });
  }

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
              'Search News',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: AppColors.getAppBarColor(themeProvider.isDarkMode),
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: AppColors.getIconColor(themeProvider.isDarkMode),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Column(
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: _onSearchSubmitted,
                  onChanged: _onSearchChanged,
                  style: TextStyle(
                    color: AppColors.getTextColor(themeProvider.isDarkMode),
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search for news articles...',
                    hintStyle: TextStyle(
                      color: AppColors.greyColor,
                      fontSize: 16,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.getIconColor(themeProvider.isDarkMode),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: AppColors.getIconColor(
                                themeProvider.isDarkMode,
                              ),
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchResults = [];
                                _hasSearched = false;
                                _errorMessage = '';
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.getCardColor(themeProvider.isDarkMode),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),

              // Results Section
              Expanded(child: _buildResultsSection(themeProvider)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildResultsSection(AppThemeProvider themeProvider) {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: AppColors.getTextColor(themeProvider.isDarkMode),
            ),
            const SizedBox(height: 16),
            Text(
              'Searching...',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    if (!_hasSearched) {
      return _buildSearchHistory(themeProvider);
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: AppColors.greyColor),
            const SizedBox(height: 16),
            Text(
              _errorMessage,
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.article_outlined, size: 64, color: AppColors.greyColor),
            const SizedBox(height: 16),
            Text(
              'No articles found',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try different keywords or check your spelling',
              style: TextStyle(color: AppColors.greyColor, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            '${_searchResults.length} result${_searchResults.length == 1 ? '' : 's'} found',
            style: TextStyle(
              color: AppColors.getTextColor(themeProvider.isDarkMode),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _searchResults.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NewsItem(news: _searchResults[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSearchHistory(AppThemeProvider themeProvider) {
    if (_searchHistory.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 64, color: AppColors.greyColor),
            const SizedBox(height: 16),
            Text(
              'Search for news articles',
              style: TextStyle(
                color: AppColors.getTextColor(themeProvider.isDarkMode),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Enter keywords to find relevant news',
              style: TextStyle(color: AppColors.greyColor, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Searches',
                style: TextStyle(
                  color: AppColors.getTextColor(themeProvider.isDarkMode),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () async {
                  await SearchHistory.clearSearchHistory();
                  await _loadSearchHistory();
                },
                child: Text(
                  'Clear All',
                  style: TextStyle(color: AppColors.greyColor, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _searchHistory.length,
            itemBuilder: (context, index) {
              final searchTerm = _searchHistory[index];
              return Card(
                color: AppColors.getCardColor(themeProvider.isDarkMode),
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(
                    Icons.history,
                    color: AppColors.getIconColor(themeProvider.isDarkMode),
                  ),
                  title: Text(
                    searchTerm,
                    style: TextStyle(
                      color: AppColors.getTextColor(themeProvider.isDarkMode),
                      fontSize: 16,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      Icons.close,
                      color: AppColors.getIconColor(themeProvider.isDarkMode),
                      size: 20,
                    ),
                    onPressed: () async {
                      await SearchHistory.removeSearchTerm(searchTerm);
                      await _loadSearchHistory();
                    },
                  ),
                  onTap: () {
                    _searchController.text = searchTerm;
                    _onSearchSubmitted(searchTerm);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
