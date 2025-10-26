import 'package:news/models/sources.dart';

class SourceResponce {
  String? status;
  List<Sources>? sources;

  SourceResponce({this.status, this.sources});

  SourceResponce.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['sources'] != null) {
      sources = <Sources>[];
      json['sources'].forEach((v) {
        sources!.add(new Sources.fromJson(v));
      });
    }
  }
}
