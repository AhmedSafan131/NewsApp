import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/end_points.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/source_response.dart';

class ApiManger {
  // Get Sources API
  static Future<SourceResponse?> getSources() async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
      'apiKey': ApiConstants.apiKey,
    });

    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return SourceResponse.fromJson(json);
    } catch (e) {
      print('Error in getSources: $e');
      return null;
    }
  }

  // Get News By Source ID API
  static Future<NewsResponse?> getNewsBySourceId(String? sourceId) async {
    if (sourceId == null || sourceId.isEmpty) {
      print('Error: sourceId is null or empty');
      return null; // Instead of throwing, return null to handle safely
    }

    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });

    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      print('Error in getNewsBySourceId: $e');
      return null;
    }
  }

  // Search News API
  static Future<NewsResponse?> searchNews(String query) async {
    if (query.trim().isEmpty) {
      print('Error: search query is empty');
      return null;
    }

    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'q': query.trim(),
      'language': 'en',
      'sortBy': 'publishedAt',
    });

    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      print('Error in searchNews: $e');
      return null;
    }
  }
}
