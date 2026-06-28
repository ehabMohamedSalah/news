import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/ArticleResponse.dart';
import '../model/SourceResponse.dart';
import 'api_constant.dart';
import 'end_points.dart';

class ApiManager {

  /// Get all sources for a specific category
  static Future<SourceResponse> getSources(String category) async {
    Uri url = Uri.https(
      ApiConstant.baseUrl,
      EndPoints.sourceEndpoint,
      {
        'apiKey': ApiConstant.apiKey,
        'category': category,
      },
    );

    var response = await http.get(url);

    var json = jsonDecode(response.body);

    SourceResponse sourceResponse =
    SourceResponse.fromJson(json);

    if (sourceResponse.status == "error") {
      throw Exception(sourceResponse.message);
    }

    return sourceResponse;
  }

  /// Get top headlines for a specific source
  static Future<ArticleResponse> getNewsBySourceId(
      String sourceId) async {
    Uri url = Uri.https(
      ApiConstant.baseUrl,
      EndPoints.topHeadlinesEndpoint,
      {
        'apiKey': ApiConstant.apiKey,
        'sources': sourceId,
      },
    );

    var response = await http.get(url);

    var json = jsonDecode(response.body);

    ArticleResponse articleResponse =
    ArticleResponse.fromJson(json);

    if (articleResponse.status == "error") {
      throw Exception(articleResponse.message);
    }

    return articleResponse;
  }
}