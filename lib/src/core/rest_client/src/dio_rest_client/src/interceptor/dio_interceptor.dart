import 'dart:io';

import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:golub/src/feature/app/logic/not_auth_logic.dart';

/// `DioInterceptor` - This class is used to intercept `dio` errors.
class DioInterceptor extends Interceptor {
  const DioInterceptor();

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final errorMessage = _parseDioError(err);

    if ((err.response?.statusCode ?? 0) == HttpStatus.unauthorized) {
      NotAuthLogic().statusSubject.add(401);
      return handler.reject(
        DioException(
          error: err,
          message: errorMessage,
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
        ),
      );
    }

    return handler.reject(
      DioException(
        error: err,
        message: errorMessage,
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
      ),
    );
  }

  /// Return text of error message based on Error type
  String _parseDioError(DioException error) {
    final dynamic responseData = error.response?.data;
    final Map<String, dynamic>? dataMap = responseData is Map<String, dynamic> ? responseData : null;
    final String? message = dataMap?['message'] as String?;

    switch (error.response?.statusCode) {
      case HttpStatus.unauthorized:
        return message ?? 'Not authorized. Please log in again!';
      case HttpStatus.notFound:
        return message ?? 'The content you are looking for has not been found!';
      case HttpStatus.requestEntityTooLarge:
        return 'Request Entity Too Large';
      case HttpStatus.internalServerError:
        return message ?? 'Something is wrong with our servers, the problem will be solved soon!';
      default:
        try {
          _sentryLogger(error: error, stackTrace: error.stackTrace);
        } catch (_) {}
        return message ?? (error.response?.statusCode != null
            ? 'HTTP (${error.response?.statusCode}) ${error.type.name} - ${error.response?.data}'
            : 'NetworkException: ${error.type.name}');
    }
  }

  /// Send error to Sentry
  void _sentryLogger({required Object error, required StackTrace stackTrace}) {
    Sentry.captureException(error, stackTrace: stackTrace);
  }
}
