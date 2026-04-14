import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wholesumapp/core/network/app_config.dart';
import 'package:wholesumapp/core/network/http_client.dart';
import 'package:wholesumapp/core/network/network_service.dart';

// Common options for Dio instances
final commonBaseOptions = BaseOptions(
  connectTimeout: const Duration(milliseconds: NetworkService.connectTimeout),
  receiveTimeout: const Duration(milliseconds: NetworkService.receiveTimeout),
  followRedirects: false,
  headers: {},
);

// Base options for primary Dio instance
final primaryBaseOptions =
    commonBaseOptions.copyWith(baseUrl: AppConfig.baseUrl);

// Pretty logger for Dio
final prettyDioLogger = PrettyDioLogger(
    requestHeader: kDebugMode,
    requestBody: kDebugMode,
    responseHeader: kDebugMode);

// Dio providers
final primaryDioProvider =
    Provider<Dio>((ref) => _configureDio(primaryBaseOptions, prettyDioLogger));

final primaryClientServiceProvider = Provider<HttpClient>(
  (ref) => HttpClient.internal(dio: ref.watch(primaryDioProvider)),
);

// Function to configure Dio with options and interceptors
Dio _configureDio(BaseOptions options, Interceptor interceptor) =>
    Dio(options)..interceptors.add(interceptor);

HttpClient baseOptions(BaseOptions option, {String? baseUrl}) =>
    HttpClient.internal(
        dio: Dio(option.copyWith(baseUrl: baseUrl))
          ..interceptors.add(prettyDioLogger));
