import 'dart:convert';

import 'package:golub/src/core/constant/localization/localization.dart';
import 'package:golub/src/core/utils/talker_logger_util.dart';
import 'package:golub/src/feature/auth/database/auth_dao.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';
import 'package:golub/src/feature/settings/data/app_settings_datasource.dart';
import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

class DioClient {
  factory DioClient({
    required String baseUrl,
    required Interceptor interceptor,
    required IAuthDao authDao,
    required PackageInfo packageInfo,
    required AppSettingsDatasource appSettingsDS,
    // required ISettingsDao settings,
    Dio? initialDio,
    bool useInterceptorWrapper = true,
  }) =>
      DioClient._internal(
        baseUrl: baseUrl,
        initialDio: initialDio,
        interceptor: interceptor,
        authDao: authDao,
        packageInfo: packageInfo,
        appSettingsDS: appSettingsDS,
        // settings: settings,
        useInterceptorWrapper: useInterceptorWrapper,
      );

  DioClient._internal({
    required String baseUrl,
    required Interceptor interceptor,
    required IAuthDao authDao,
    required PackageInfo packageInfo,
    // required ISettingsDao settings,
    required AppSettingsDatasource appSettingsDS,
    required Dio? initialDio,
    required bool useInterceptorWrapper,
  }) : dio = initialDio ?? Dio(BaseOptions(baseUrl: baseUrl)) {
    _initInterceptors(
      dioInterceptor: interceptor,
      authDao: authDao,
      packageInfo: packageInfo,
      appSettingsDS: appSettingsDS,
      // settings: settings,
      useInterceptorWrapper: useInterceptorWrapper,
    );
  }

  final Dio dio;

  void _initInterceptors({
    required Interceptor dioInterceptor,
    required IAuthDao authDao,
    required PackageInfo packageInfo,
    // required ISettingsDao settings,
    required AppSettingsDatasource appSettingsDS,
    required bool useInterceptorWrapper,
  }) {
    if (useInterceptorWrapper) {
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            options.headers['Accept'] = 'application/json';
            options.headers['version'] = packageInfo.version;
            final appSettings = await appSettingsDS.getAppSettings();

            // Set Accept-Language for ALL requests (both authenticated and public guest ones)
            options.headers['Accept-Language'] =
                appSettings?.locale?.languageCode ?? Localization.computeDefaultLocale().languageCode;

            final userStr = authDao.user.value;
            if (userStr != null) {
              final auth = AuthDTO.fromJson(jsonDecode(userStr) as Map<String, dynamic>);
              if (auth.token != null) {
                options.headers['Authorization'] = 'Bearer ${auth.token!}';
              }
            }

            return handler.next(options);
          },
          onError: (e, handler) async => handler.next(e),
        ),
      );
    }

    /// Adds `TalkerDioLogger` to intercept Dio requests and responses and
    /// log them using Talker service.
    dio.interceptors.add(
      TalkerDioLogger(
        talker: TalkerLoggerUtil.talker,
        settings: const TalkerDioLoggerSettings(
          // printResponseHeaders: true,
          printRequestData: true,
          printResponseData: true,
        ),
      ),
    );

    dio.interceptors.add(dioInterceptor);
  }
}
