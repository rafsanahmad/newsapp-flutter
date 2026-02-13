import '../../domain/entities/news_article.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_datasource.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NewsArticle>> getTopHeadlines({
    String? country,
    String? category,
  }) async {
    return await remoteDataSource.getTopHeadlines(
      country: country,
      category: category,
    );
  }
}
