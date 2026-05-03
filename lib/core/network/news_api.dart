import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/features/home/data/models/news_model.dart';
import 'package:news_app/features/home/data/models/result_model.dart';

class NewsApi {
  Future<ResultModel<NewsModelDto>> getNews() async {
    try {
      final url = Uri.https("newsapi.org", "v2/everything", {
        "q": "tesla",
        "from": "2026-04-03",
        "sortBy": "publishedAt",
        "apiKey": "2ec30e79c7234f37852a9ccba09462d2",
      });
      final response = await http.get(url);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        String responseBody = response.body;
        Map<String, dynamic> responseJson = jsonDecode(responseBody);
        final newsModel = NewsModelDto.fromJson(responseJson);
        return Scuss(newsModel);
      } else {
        return Error("Failed to fetch news: ${response.statusCode}");
      }
    } catch (e) {
      return Error(e.toString());
    }
  }
}




// two entity