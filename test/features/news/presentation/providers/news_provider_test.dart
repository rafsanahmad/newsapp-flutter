import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:news_app/features/news/presentation/providers/news_provider.dart';
import 'package:news_app/features/news/domain/repositories/news_repository.dart';
import 'package:news_app/features/news/domain/entities/news_article.dart';

import 'news_provider_test.mocks.dart';

@GenerateMocks([NewsRepository])
void main() {
  late NewsProvider provider;
  late MockNewsRepository mockRepository;

  setUp(() {
    mockRepository = MockNewsRepository();
    provider = NewsProvider(repository: mockRepository);
  });

  group('NewsProvider', () {
    test('initial state is correct', () {
      expect(provider.status, NewsStatus.initial);
      expect(provider.articles, isEmpty);
      expect(provider.errorMessage, isNull);
      expect(provider.isLoading, false);
      expect(provider.hasError, false);
    });

    test('fetchTopHeadlines sets status to loading and then loaded on success', () async {
      // Arrange
      final articles = [
        const NewsArticle(
          title: 'Test Title',
          description: 'Test Description',
        ),
      ];
      when(mockRepository.getTopHeadlines()).thenAnswer((_) async => articles);

      // Act
      final future = provider.fetchTopHeadlines();

      // Assert: Check for loading state immediately
      expect(provider.status, NewsStatus.loading);
      expect(provider.isLoading, true);

      // Wait for the future to complete
      await future;

      // Assert: Check for loaded state
      expect(provider.status, NewsStatus.loaded);
      expect(provider.articles, isA<List<NewsArticle>>());
      expect(provider.articles.length, 1);
      expect(provider.articles.first.title, 'Test Title');
      expect(provider.isLoading, false);
      expect(provider.hasError, false);
      expect(provider.errorMessage, isNull);
    });

    test('fetchTopHeadlines sets status to loading and then error on failure', () async {
      // Arrange
      when(mockRepository.getTopHeadlines())
          .thenThrow(Exception('Network error'));

      // Act
      final future = provider.fetchTopHeadlines();

      // Assert: Check for loading state immediately
      expect(provider.status, NewsStatus.loading);
      expect(provider.isLoading, true);

      // Wait for the future to complete
      await future;

      // Assert: Check for error state
      expect(provider.status, NewsStatus.error);
      expect(provider.hasError, true);
      expect(provider.errorMessage, 'Exception: Network error');
      expect(provider.articles, isEmpty);
      expect(provider.isLoading, false);
    });
  });
}
