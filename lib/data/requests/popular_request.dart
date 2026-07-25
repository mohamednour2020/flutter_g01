import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_g01/domain/models/popular_response_model.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static const String _apiKey = '2dfe23358236069710a379edd4c65a6b';
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  final Dio _dio;

  ApiService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: _baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
              queryParameters: {'api_key': _apiKey},
            ),
          );

  // ✅ رجّعنا Future<PopularResponseModel> مش List منه
  Future<List<PopularResponseModel>> getPopularPeople({int page = 1}) async {
    try {
      final response = await _dio.get(
        '/person/popular',
        queryParameters: {'page': page},
      );

      if (response.statusCode == 200) {
        // ✅ fromJson بترجع Object واحد فيه results جواه
        List<dynamic> resultToJson = response.data["results"];

        return resultToJson
            .map((item) => PopularResponseModel.fromJson(item))
            .toList();
      } else {
        throw ApiException(
          'فشل تحميل البيانات، كود الخطأ: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ApiException('انتهت مهلة الاتصال، تأكد من الإنترنت وحاول تاني');
      } else if (e.type == DioExceptionType.connectionError) {
        throw ApiException('لا يوجد اتصال بالإنترنت');
      } else if (e.response != null) {
        throw ApiException(
          'خطأ من السيرفر (${e.response?.statusCode}): ${e.response?.statusMessage}',
        );
      } else {
        throw ApiException('حدث خطأ غير متوقع: ${e.message}');
      }
    } catch (e) {
      throw ApiException('حدث خطأ غير متوقع: $e');
    }
  }
}
