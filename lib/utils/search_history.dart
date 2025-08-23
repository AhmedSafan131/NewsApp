import 'package:shared_preferences/shared_preferences.dart';

class SearchHistory {
  static const String _key = 'search_history';
  static const int _maxHistorySize = 10;

  // Get search history
  static Future<List<String>> getSearchHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final history = prefs.getStringList(_key) ?? [];
      return history;
    } catch (e) {
      print('Error getting search history: $e');
      return [];
    }
  }

  // Add search term to history
  static Future<void> addSearchTerm(String term) async {
    if (term.trim().isEmpty) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> history = prefs.getStringList(_key) ?? [];

      // Remove if already exists (to move to top)
      history.remove(term.trim());

      // Add to beginning
      history.insert(0, term.trim());

      // Keep only the most recent searches
      if (history.length > _maxHistorySize) {
        history = history.take(_maxHistorySize).toList();
      }

      await prefs.setStringList(_key, history);
    } catch (e) {
      print('Error adding search term: $e');
    }
  }

  // Clear search history
  static Future<void> clearSearchHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (e) {
      print('Error clearing search history: $e');
    }
  }

  // Remove specific search term
  static Future<void> removeSearchTerm(String term) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> history = prefs.getStringList(_key) ?? [];
      history.remove(term);
      await prefs.setStringList(_key, history);
    } catch (e) {
      print('Error removing search term: $e');
    }
  }
}
