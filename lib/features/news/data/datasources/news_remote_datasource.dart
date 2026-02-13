import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/news_article.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsArticle>> getTopHeadlines({
    String? country,
    String? category,
  });
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final http.Client client;

  NewsRemoteDataSourceImpl({http.Client? client})
      : client = client ?? http.Client();

  @override
  Future<List<NewsArticle>> getTopHeadlines({
    String? country,
    String? category,
  }) async {
    try {
      final url = ApiConstants.getTopHeadlinesUrl(
        country: country,
        category: category,
      );

      final response = await client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final articles = data['articles'] as List<dynamic>?;

        if (articles != null) {
          return articles
              .map((article) => NewsArticle.fromJson(
                    article as Map<String, dynamic>,
                  ),)
              .toList();
        }
        return [];
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }
}

