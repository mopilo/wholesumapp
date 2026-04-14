import 'package:dio/dio.dart';

abstract class WholesumUseCaseWithOutParam<T> {
  T execute([CancelToken? cancelToken]);
}

abstract class WholesumUseCaseWithOptionalParam<TInput, TReturn> {
  Future<TReturn?> execute({TInput? parameter, CancelToken? cancelToken});
}

abstract class WholesumUseCaseWithRequiredParam<TInput, TReturn> {
  Future<TReturn?> execute(
      {required TInput parameter, CancelToken? cancelToken});
}
