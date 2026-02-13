import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/news_provider.dart';
import '../widgets/news_list_item.dart';
import '../widgets/news_error_widget.dart';
import '../widgets/news_loading_widget.dart';

class NewsListPage extends StatefulWidget {
  const NewsListPage({super.key});

  @override
  State<NewsListPage> createState() => _NewsListPageState();
}

class _NewsListPageState extends State<NewsListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsProvider>().fetchTopHeadlines();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today\'s News'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<NewsProvider>().fetchTopHeadlines();
            },
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, newsProvider, _) {
          if (newsProvider.isLoading) {
            return const NewsLoadingWidget();
          }

          if (newsProvider.hasError) {
            return NewsErrorWidget(
              message: newsProvider.errorMessage ?? 'Unknown error',
              onRetry: () {
                newsProvider.fetchTopHeadlines();
              },
            );
          }

          if (newsProvider.articles.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.article_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No news available',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await newsProvider.fetchTopHeadlines();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: newsProvider.articles.length,
              itemBuilder: (context, index) {
                final article = newsProvider.articles[index];
                return NewsListItem(
                  article: article,
                  onTap: () {
                    context.pushNamed(
                      'news-detail',
                      extra: article.toJson(),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
