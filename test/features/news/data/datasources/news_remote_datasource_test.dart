import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:news_app/features/news/data/datasources/news_remote_datasource.dart';
import 'package:news_app/features/news/domain/entities/news_article.dart';

import 'news_remote_datasource_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late NewsRemoteDataSourceImpl dataSource;
  late MockClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockClient();
    dataSource = NewsRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('getTopHeadlines', () {
    final uri = Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=YOUR_API_KEY');

    test('should return list of NewsArticle when API call is successful', () async {
      // Arrange
      final jsonResponse = '''
      {
        "status": "ok",
        "totalResults": 1,
        "articles": [
          {
            "source": {"id": "test", "name": "Test Source"},
            "author": "Test Author",
            "title": "Test Title",
            "description": "Test Description",
            "url": "https://test.com",
            "urlToImage": "https://test.com/image.jpg",
            "publishedAt": "2024-01-01T00:00:00Z",
            "content": "Test Content"
          }
        ]
      }
      ''';

      when(mockHttpClient.get(uri)).thenAnswer(
        (_) async => http.Response(jsonResponse, 200),
      );

      // Act
      final result = await dataSource.getTopHeadlines();

      // Assert
      expect(result, isA<List<NewsArticle>>());
      expect(result.length, 1);
      expect(result.first.title, 'Test Title');
      expect(result.first.author, 'Test Author');
    });

    test('should throw exception when API call fails', () async {
      // Arrange
      when(mockHttpClient.get(uri)).thenAnswer(
        (_) async => http.Response('Error', 500),
      );

      // Act & Assert
      expect(
        () => dataSource.getTopHeadlines(),
        throwsA(isA<Exception>()),
      );
    });

    test('should return empty list when articles are null', () async {
      // Arrange
      final jsonResponse = '''
      {
        "status": "ok",
        "totalResults": 0,
        "articles": null
      }
      ''';

      when(mockHttpClient.get(uri)).thenAnswer(
        (_) async => http.Response(jsonResponse, 200),
      );

      // Act
      final result = await dataSource.getTopHeadlines();

      // Assert
      expect(result, isEmpty);
    });

    test('should return empty list when articles are empty', () async {
      // Arrange
      final jsonResponse = '''
      {
        "status": "ok",
        "totalResults": 0,
        "articles": []
      }
      ''';

      when(mockHttpClient.get(uri)).thenAnswer(
        (_) async => http.Response(jsonResponse, 200),
      );

      // Act
      final result = await dataSource.getTopHeadlines();

      // Assert
      expect(result, isEmpty);
    });
  });
}
