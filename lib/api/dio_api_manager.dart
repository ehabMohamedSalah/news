import 'package:dio/dio.dart';

import '../model/ArticleResponse.dart';
import '../model/SourceResponse.dart';
import 'api_constant.dart';
import 'end_points.dart';

class DioApiManager {
  static late Dio dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.baseUrl,
        validateStatus: (status) {
          return status != null && status < 500;
        },
      ),
    );
  }

  /// Get all sources for a specific category
  static Future<SourceResponse> getSource(String categoryId) async {
    try {
      final response = await dio.get(
        EndPoints.sourceEndpoint,
        queryParameters: {
          'apiKey': ApiConstant.apiKey,
          'category': categoryId,
        },
      );

      final sourceResponse = SourceResponse.fromJson(response.data);

      if (sourceResponse.status == "error") {
        throw Exception(sourceResponse.message);
      }

      return sourceResponse;
    } catch (e) {
      rethrow;
    }
  }

  /// Get top headlines for a specific source
  static Future<ArticleResponse> getNewsBySourceId(
      String sourceId) async {
    try {
      final response = await dio.get(
        EndPoints.topHeadlinesEndpoint,
        queryParameters: {
          'apiKey': ApiConstant.apiKey,
          'sources': sourceId,
        },
      );

      final articleResponse =
      ArticleResponse.fromJson(response.data);

      if (articleResponse.status == "error") {
        throw Exception(articleResponse.message);
      }

      return articleResponse;
    } catch (e) {
      rethrow;
    }
  }

  /// Generic GET Request
  Future<Response> getRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: Options(
        headers: headers,
      ),
    );
  }

  /// Generic POST Request
  Future<Response> postRequest({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.post(
      endpoint,
      data: body,
      options: Options(
        headers: headers,
      ),
    );
  }

  /// Generic PUT Request
  Future<Response> putRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.put(
      endpoint,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: headers,
      ),
    );
  }

  /// Generic PATCH Request
  Future<Response> patchRequest({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.patch(
      endpoint,
      data: body,
      options: Options(
        headers: headers,
      ),
    );
  }

  /// Generic DELETE Request
  Future<Response> deleteRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.delete(
      endpoint,
      queryParameters: queryParameters,
      options: Options(
        headers: headers,
      ),
    );
  }
}