import 'package:dio/dio.dart';

import '../constants/enums/exception_enums.dart';
import 'error_handling/custom_exception.dart';
import 'error_handling/dio_exception.dart';

class DioHelper {
  final Dio dio;

  DioHelper(this.dio);

  Future<Response> getData({required String url}) async {
    try {
      return await dio.get(url);
    } on DioException catch (exception) {
      final CustomStatusCodeErrorType errorType = DioExceptions.fromDioError(
        exception,
      ).errorType;
      String errorMessage = '';
      if (DioExceptions.fromDioError(exception).errorMassage.isEmpty) {
        errorMessage = exception.response?.data["message"] ?? exception.message;
      } else {
        errorMessage = DioExceptions.fromDioError(exception).errorMassage;
      }

      throw CustomException(errorType, 'error.png', errorMassage: errorMessage);
    } catch (e) {
      throw CustomException(CustomStatusCodeErrorType.unExcepted, 'error.png');
    }
  }

  Future<Response> postData({
    required String url,
    required dynamic data,
  }) async {
    try {
      final response = await dio.post(
        url,
        data: data,
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      return response;
    } on DioException catch (exception) {
      final errorType = DioExceptions.fromDioError(exception).errorType;

      final errorMessage = DioExceptions.fromDioError(exception).errorMassage;

      throw CustomException(errorType, 'error.png', errorMassage: errorMessage);
    } catch (error) {
      throw CustomException(CustomStatusCodeErrorType.unExcepted, 'error.png');
    }
  }

  // Future<ResponseModel<T>> post<T>(String path, {dynamic data}) async {
  //   try {
  //     final resp = await dio.post(path, data: data);
  //     // Success structure assumed: {"status": true, "data": {...}, "message": ""}
  //     return ResponseModel<T>.fromJson(resp.data as Map<String, dynamic>);
  //   } on DioException catch (e) {
  //     rethrow;
  //   }
  // }
}
