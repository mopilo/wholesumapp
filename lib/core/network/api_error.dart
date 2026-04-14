import 'package:dio/dio.dart';

import 'api_error_model.dart';

/// Helper class for converting [DioException] into readable formats
class ApiError {
  int? errorType = 0;
  ApiErrorModel? apiErrorModel;

  String? errorDescription;

  ApiError({this.errorDescription});

  ApiError.fromDio(Object dioError) {
    _handleError(dioError);
  }

  Future<void> _handleError(Object error) async {
    if (error is DioException) {
      final DioException dioError = error;
      switch (dioError.type) {
        case DioExceptionType.cancel:
          errorDescription = "Request was cancelled";
        case DioExceptionType.connectionTimeout:
          errorDescription = "Connection timeout";
        case DioExceptionType.unknown:
          errorDescription = "Internet connection failed";
        case DioExceptionType.receiveTimeout:
          errorDescription = "Receive timeout";
        case DioExceptionType.badResponse:
          errorDescription =
              await extractDescriptionFromResponse(dioError.response);
        case DioExceptionType.sendTimeout:
          errorDescription = "Connection timeout";
        case DioExceptionType.badCertificate:
          errorDescription = "Bad certificate";
        case DioExceptionType.connectionError:
          errorDescription = "Connection error";
      }
    } else {
      errorDescription = "Oops an error occurred, we are fixing it";
    }
  }

  Future<String?> extractDescriptionFromResponse(
      Response<dynamic>? response) async {
    String message = "";
    errorType = response?.statusCode;

    try {
      switch (errorType) {
        case 400:
        case 401:
        case 404:
        case 428:
        case 423:
        case 417:
        case 429:
        case 426:
        case 500:
          message = ApiErrorModel.fromJson(response?.data).message ??
              ApiErrorModel.fromJson(response?.data).responseDescription ??
              '';

          if (message.isNotEmpty) return message;

          throw Exception('ResponseCode: ${response?.data}');

        default:
          message = 'An unknown error occurred!';
          throw Exception('ResponseCode: ${response?.data}');
      }
    } catch (e) {
      // log error if needed
    }

    return message;
  }

  @override
  String toString() => errorDescription ?? '';
}
