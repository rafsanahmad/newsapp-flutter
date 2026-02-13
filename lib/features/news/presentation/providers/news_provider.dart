import 'package:flutter/foundation.dart';
import '../../domain/entities/news_article.dart';
import '../../domain/repositories/news_repository.dart';

enum NewsStatus { initial, loading, loaded, error }

class NewsProvider extends ChangeNotifier {
  final NewsRepository repository;

  NewsProvider({required this.repository});

  NewsStatus _status = NewsStatus.initial;
  List<NewsArticle> _articles = [];
  String? _errorMessage;

  NewsStatus get status => _status;
  List<NewsArticle> get articles => _articles;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == NewsStatus.loading;
  bool get hasError => _status == NewsStatus.error;

  Future<void> fetchTopHeadlines({
    String? country,
    String? category,
  }) async {
    _status = NewsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _articles = await repository.getTopHeadlines(
        country: country,
        category: category,
      );
      _status = NewsStatus.loaded;
    } catch (e) {
      _status = NewsStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    notifyListeners();
  }
}
