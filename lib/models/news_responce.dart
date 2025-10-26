import 'articals.dart';

class NewsResponce {
  String? status;
  int? totalResults;
  List<Articles>? articles;

  NewsResponce({this.status, this.totalResults, this.articles});

  NewsResponce.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = <Articles>[];
      json['articles'].forEach((v) {
        articles!.add(new Articles.fromJson(v));
      });
    }
  }
}