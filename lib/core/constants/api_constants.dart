class ApiConstants {
  static const String baseUrl = 'https://newsapi.org/v2';
  static const String apiKey = 'YOUR_API_KEY'; // Replace with your NewsAPI key
  static const String topHeadlinesEndpoint = '/top-headlines';
  
  static String getTopHeadlinesUrl({
    String? country,
    String? category,
  }) {
    final countryParam = country ?? 'us';
    final categoryParam = category ?? '';
    
    var url = '$baseUrl$topHeadlinesEndpoint?country=$countryParam';
    if (categoryParam.isNotEmpty) {
      url += '&category=$categoryParam';
    }
    url += '&apiKey=$apiKey';
    
    return url;
  }
}
