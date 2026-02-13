import 'package:go_router/go_router.dart';
import '../../features/news/presentation/pages/news_list_page.dart';
import '../../features/news/presentation/pages/news_detail_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'news-list',
        builder: (context, state) => const NewsListPage(),
      ),
      GoRoute(
        path: '/detail',
        name: 'news-detail',
        builder: (context, state) {
          final article = state.extra as Map<String, dynamic>;
          return NewsDetailPage(article: article);
        },
      ),
    ],
  );
}
