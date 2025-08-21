import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/Api/api_constants.dart';
import 'package:news/models/news_response/news_response.dart';
import 'package:news/models/sources_request/sources_request.dart';

class ApiService {
  static Future<SourcesRequest> getSource(String categoryId) async {
    Uri uri = Uri.https(ApiConstants.baseUrl, ApiConstants.sourcesEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryId,
    });
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return SourcesRequest.fromJson(json);
  }

  static Future<NewsResponse> getNews(String sourceId) async {
    Uri uri = Uri.https(ApiConstants.baseUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return NewsResponse.fromJson(json);
  }
}
