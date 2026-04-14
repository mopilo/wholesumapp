import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:wholesumapp/app/app.locator.dart';
import 'package:wholesumapp/core/manager/session_manager.dart';
import 'package:wholesumapp/core/network/app_config.dart';
import 'package:wholesumapp/utils/response_handler.dart';

import 'api_error.dart';

void printWrapped(String text) {
  final pattern = RegExp('.{1,800}');
  pattern.allMatches(text).forEach((match) => print(match.group(0)));
}

void printDioLogs(Object object) {
  printWrapped(object.toString());
}

class NetworkService with ResponseHandler {
  static const int connectTimeout = 110000;
  static const int receiveTimeout = 110000;
  Dio? dio;

  final _session = locator<SessionManager>();

  NetworkService() {
    _initialiseDio();
  }

  Future<void> _initialiseDio() async {
    dio = Dio(BaseOptions(
        connectTimeout: const Duration(milliseconds: connectTimeout),
        receiveTimeout: const Duration(milliseconds: receiveTimeout),
        headers: {},
        baseUrl: AppConfig.baseUrl));

    if (kDebugMode) {
      dio!.interceptors
        ..add(PrettyDioLogger(requestBody: true))
        ..add(LogInterceptor(requestBody: true, logPrint: printDioLogs));
    }
  }

  NetworkService.test(this.dio);

  Future<Response> call(String path, RequestMethod method,
      {Map<String, dynamic>? queryParams,
      data,
      FormData? formData,
      ResponseType responseType = ResponseType.json,
      Options? options,
      classTag = '',
      String? alternativeContentType}) async {
    Response response;
    final params = queryParams ?? {};
    if (params.keys.contains("searchTerm")) {
      params["searchTerm"] = Uri.encodeQueryComponent(params["searchTerm"]);
    }
    try {
      switch (method) {
        case RequestMethod.post:
          response = await dio!.post(path,
              queryParameters: params,
              data: data,
              options: options ??
                  await _getOption(
                      alternativeContentType: alternativeContentType));
        case RequestMethod.get:
          response = await dio!.get(path,
              queryParameters: params,
              options: await _getOption(
                  alternativeContentType: alternativeContentType));
        case RequestMethod.put:
          response = await dio!.put(path,
              queryParameters: params,
              data: data,
              options: await _getOption(
                  alternativeContentType: alternativeContentType));
        case RequestMethod.patch:
          response = await dio!.patch(path,
              queryParameters: params,
              data: data,
              options: await _getOption(
                  alternativeContentType: alternativeContentType));
        case RequestMethod.delete:
          response = await dio!.delete(path,
              queryParameters: params,
              data: data,
              options: await _getOption(
                  alternativeContentType: alternativeContentType));
        case RequestMethod.upload:
          response = await dio!.post(path,
              data: formData,
              queryParameters: params,
              options: options ??
                  Options(headers: {"Content-Type": "multipart/form-data"}),
              onSendProgress: (sent, total) {});
      }
      return response;
    } catch (error, stackTrace) {
      final apiError = ApiError.fromDio(error);
      if (apiError.errorType == 401) {
        // handleExpiredToken(context);
      }
      return Future.error(apiError, stackTrace);
    }
  }

  Future<Options> _getOption({String? alternativeContentType}) async {
    final String contentType =
        alternativeContentType ?? Headers.formUrlEncodedContentType;
    return Options(contentType: contentType, headers: {
      "Authorization": "Bearer ${_session.accessToken}",
    });
  }
}

enum RequestMethod { post, get, put, delete, upload, patch }
