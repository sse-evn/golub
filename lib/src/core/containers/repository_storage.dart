import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/feature/communication/data/chat_ws_service.dart';
import 'package:golub/src/feature/communication/data/communication_remote_ds.dart';
import 'package:golub/src/feature/communication/data/communication_repository.dart';
import 'package:golub/src/feature/communication/data/call_ws_service.dart';
import 'package:golub/src/feature/communication/data/webrtc_ws_service.dart';
import 'package:golub/src/feature/communication/data/call_repository.dart';
import 'package:golub/src/feature/settings/data/app_settings_datasource.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/core/rest_client/src/dio_rest_client/src/dio_client.dart';
import 'package:golub/src/core/rest_client/src/dio_rest_client/src/interceptor/dio_interceptor.dart';
import 'package:golub/src/core/rest_client/src/dio_rest_client/src/rest_client_dio.dart';
import 'package:golub/src/feature/auth/data/auth_remote_ds.dart';
import 'package:golub/src/feature/auth/data/auth_repository.dart';
import 'package:golub/src/feature/auth/database/auth_dao.dart';
import 'package:golub/src/feature/profile/data/profile_remote_ds.dart';
import 'package:golub/src/feature/profile/data/profile_repository.dart';
import 'package:golub/src/feature/friends/data/friends_remote_ds.dart';
import 'package:golub/src/feature/friends/data/friends_repository.dart';


const String _baseUrl = Constants.baseUrl;

abstract class IRepositoryStorage {
  // dao's
  IAuthDao get authDao;
  // ISettingsDao get settingsDao;
  // ITipsDao get tipsDao;

  /// Network
  IRestClient get restClient;
  
  /// WebSocket Services
  IChatWebSocketService get chatWebSocketService;

  // Repositories
  // ISettingsRepository get settings;
  IAuthRepository get authRepository;
  IProfileRepository get profileRepository;
  ICommunicationRepository get communicationRepository;
  IFriendsRepository get friendsRepository;
  ICallRepository get callRepository;

  // Data sources
  IAuthRemoteDS get authRemoteDS;
  IProfileRemoteDS get profileRemoteDS;
  ICommunicationRemoteDS get communicationRemoteDS;
  IFriendsRemoteDS get friendsRemoteDS;


  void close();
}

class RepositoryStorage implements IRepositoryStorage {
  RepositoryStorage({
    required SharedPreferencesWithCache sharedPreferences,
    required PackageInfo packageInfo,
    required AppSettingsDatasource appSettingsDatasource,
  })  : _sharedPreferences = sharedPreferences,
        _packageInfo = packageInfo,
        _appSettingsDatasource = appSettingsDatasource;
  final SharedPreferencesWithCache _sharedPreferences;
  final PackageInfo _packageInfo;
  IRestClient? _restClient;
  final AppSettingsDatasource _appSettingsDatasource;

  @override
  Future<void> close() async {
    _restClient = null;
    _chatWebSocketService?.dispose();
    _callRepository?.callWSService.dispose();
    _callRepository?.webrtcWSService.dispose();
  }

  ///
  /// Network
  ///
  @override
  IRestClient get restClient => _restClient ??= RestClientDio(
        baseUrl: '$_baseUrl/api/',
        dioClient: DioClient(
          baseUrl: '$_baseUrl/api/',
          interceptor: const DioInterceptor(),
          authDao: authDao,
          packageInfo: _packageInfo,
          appSettingsDS:  _appSettingsDatasource,
          // settings: SettingsDao(sharedPreferences: sharedPreferences),
        ),
      );
      
  ///
  /// WebSocket Services
  ///
  @override
  IChatWebSocketService get chatWebSocketService => _chatWebSocketService ??= ChatWebSocketServiceImpl();
  IChatWebSocketService? _chatWebSocketService;

  ///
  /// Repositories
  ///
  @override
  IAuthRepository get authRepository => AuthRepositoryImpl(
        remoteDS: authRemoteDS,
        authDao: authDao,
      );

  @override
  IProfileRepository get profileRepository => ProfileRepositoryImpl(
        remoteDS: profileRemoteDS
      );

  @override
  ICommunicationRepository get communicationRepository => _communicationRepository ??= CommunicationRepositoryImpl(
        remoteDS: communicationRemoteDS,
        wsService: chatWebSocketService,
  );
  ICommunicationRepository? _communicationRepository;

  @override
  IFriendsRepository get friendsRepository => _friendsRepository ??= FriendsRepositoryImpl(
        remoteDS: friendsRemoteDS,
  );
  IFriendsRepository? _friendsRepository;

  @override
  ICallRepository get callRepository => _callRepository ??= CallRepositoryImpl(
        callWSService: CallWSServiceImpl(),
        webrtcWSService: WebRTCWSServiceImpl(),
  );
  ICallRepository? _callRepository;

  ///
  /// Remote datasources
  ///
  @override
  IAuthRemoteDS get authRemoteDS => AuthRemoteDSImpl(
        restClient: restClient,
      );

  @override
  IProfileRemoteDS get profileRemoteDS => ProfileRemoteDSImpl(
        restClient: restClient,
      );

  @override
  ICommunicationRemoteDS get communicationRemoteDS => CommunicationRemoteDSImpl(
        restClient: restClient,
  );

  @override
  IFriendsRemoteDS get friendsRemoteDS => FriendsRemoteDSImpl(
        restClient: restClient,
  );


  ///
  /// Data Access Object
  ///
  @override
  IAuthDao get authDao => AuthDao(sharedPreferences: _sharedPreferences);
}
