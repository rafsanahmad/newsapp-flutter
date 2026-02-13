import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/news/domain/entities/news_article.dart';

void main() {
  group('NewsArticle', () {
    test('should create NewsArticle from json', () {
      // Arrange
      final json = {
        'author': 'Test Author',
        'title': 'Test Title',
        'description': 'Test Description',
        'url': 'https://test.com',
        'urlToImage': 'https://test.com/image.jpg',
        'publishedAt': '2024-01-01T00:00:00Z',
        'content': 'Test Content',
        'source': {'name': 'Test Source'},
      };

      // Act
      final article = NewsArticle.fromJson(json);

      // Assert
      expect(article.author, 'Test Author');
      expect(article.title, 'Test Title');
      expect(article.description, 'Test Description');
      expect(article.url, 'https://test.com');
      expect(article.urlToImage, 'https://test.com/image.jpg');
      expect(article.publishedAt, isNotNull);
      expect(article.content, 'Test Content');
      expect(article.sourceName, 'Test Source');
    });

    test('should handle missing optional fields', () {
      // Arrange
      final json = {
        'title': 'Test Title',
      };

      // Act
      final article = NewsArticle.fromJson(json);

      // Assert
      expect(article.title, 'Test Title');
      expect(article.author, isNull);
      expect(article.description, isNull);
      expect(article.url, isNull);
    });

    test('should convert to json', () {
      // Arrange
      final article = NewsArticle(
        author: 'Test Author',
        title: 'Test Title',
        description: 'Test Description',
        url: 'https://test.com',
        urlToImage: 'https://test.com/image.jpg',
        publishedAt: DateTime(2024, 1, 1),
        content: 'Test Content',
        sourceName: 'Test Source',
      );

      // Act
      final json = article.toJson();

      // Assert
      expect(json['author'], 'Test Author');
      expect(json['title'], 'Test Title');
      expect(json['description'], 'Test Description');
      expect(json['url'], 'https://test.com');
      expect(json['urlToImage'], 'https://test.com/image.jpg');
      expect(json['content'], 'Test Content');
      expect(json['source']['name'], 'Test Source');
    });
  });
}
