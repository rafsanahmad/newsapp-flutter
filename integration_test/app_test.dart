import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:news_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('News App Integration Tests', () {
    testWidgets('App launches and shows news list, loading indicator, or error', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify app bar is present
      expect(find.text('Today\'s News'), findsOneWidget);

      // Wait for news to load or error to appear
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should either show news list, loading, or error
      final hasLoading = find.text('Loading news...');
      final hasError = find.text('Error');
      final hasNewsList = find.byType(ListView);

      final isLoading = tester.any(hasLoading);
      final isError = tester.any(hasError);
      final hasData = tester.any(hasNewsList);

      expect(
        isLoading || isError || hasData,
        isTrue,
        reason: 'Expected either loading indicator, error message, or news list to be displayed.',
      );
    });

    testWidgets('Refresh button works', (WidgetTester tester) async {
      // The app is already running from the previous test.

      // Find refresh button
      final refreshButton = find.byIcon(Icons.refresh);
      expect(refreshButton, findsOneWidget);

      // Tap refresh button
      await tester.tap(refreshButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // After refresh, it should again show loading, news, or an error.
      final hasLoading = find.text('Loading news...');
      final hasError = find.text('Error');
      final hasNewsList = find.byType(ListView);

      final isLoading = tester.any(hasLoading);
      final isError = tester.any(hasError);
      final hasData = tester.any(hasNewsList);

      expect(
        isLoading || isError || hasData,
        isTrue,
        reason: 'Expected either loading indicator, error message, or news list to be displayed after refresh.',
      );
    });
  });
}
