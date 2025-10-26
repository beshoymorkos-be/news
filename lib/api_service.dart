import 'dart:convert';
import 'package:http/http.dart' as https;
import 'package:news/models/news_responce.dart';
import 'package:news/models/search_responce.dart';
import 'package:news/models/source_responce.dart';
class ApiService{
static Future<SourceResponce>getSource(String categoryId)async{
  final uri=Uri.http('newsapi.org',
  '/v2/top-headlines/sources',
    {
      'apiKey':'6a6228d9f4e3489c86aa33b5bd8a04ff',
      'category': categoryId
    },
  );
  final response= await https.get(uri);
  print('STATUS: ${response.statusCode}');
  print('BODY: ${response.body}');
  final json=jsonDecode(response.body);
  return SourceResponce.fromJson(json);



}
static Future<NewsResponce> getNews(String sourceId)async{
  final uri=Uri.http('newsapi.org',
    '/v2/top-headlines',
    {
      'apiKey':'6a6228d9f4e3489c86aa33b5bd8a04ff',
      'sources': sourceId
    },
  );
  final responce =await https.get(uri);
  final json =jsonDecode(responce.body);
  return NewsResponce.fromJson(json);
}
static Future<SearchResponce> searchNews(String query) async {
  final uri = Uri.https(
    'newsapi.org',
    '/v2/everything',
    {
      'q': query, // الكلمة اللي هتبحث بيها
      'from': '2025-08-09', // تاريخ البداية
      'to': '2025-08-09', // تاريخ النهاية
      'sortBy': 'popularity', // ترتيب النتائج
      'apiKey': '6a6228d9f4e3489c86aa33b5bd8a04ff',
    },
  );

  final response = await https.get(uri);
  final json = jsonDecode(response.body);
  return SearchResponce.fromJson(json);
}


}