import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _apiKey = '596ed58c72064bbda4ff5940cd3f3cd8';
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';
  static const String _country = 'us'; // Ví dụ: lấy tin tức từ Mỹ

  Future<List<Article>> fetchArticles() async {
    final uri = Uri.parse('$_baseUrl?country=$_country&apiKey=$_apiKey');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articlesJson = data['articles'];

      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Không thể tải tin tức. Status code: ${response.statusCode}');
    }
  }
}