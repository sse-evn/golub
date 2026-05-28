import 'dart:convert';
import 'dart:developer';

import 'package:golub/src/core/rest_client/models/basic_response.dart';
import 'package:golub/src/feature/auth/data/auth_remote_ds.dart';
import 'package:golub/src/feature/auth/database/auth_dao.dart';
import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

abstract interface class IAuthRepository {
  bool get isAuthenticated;

  AuthDTO? get user;

  Future<void> clearUser();

  // login
  Future<AuthDTO> login({required UserPayload payload});

  // logout
  Future<BasicResponse> logout();
}

class AuthRepositoryImpl implements IAuthRepository {
  const AuthRepositoryImpl({
    required IAuthRemoteDS remoteDS,
    required IAuthDao authDao,
  })  : _remoteDS = remoteDS,
        _authDao = authDao;
  final IAuthRemoteDS _remoteDS;
  final IAuthDao _authDao;

  @override
  bool get isAuthenticated => _authDao.user.value != null;

  @override
  Future<void> clearUser() async {
    try {
      await _authDao.user.remove();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthDTO> login({required UserPayload payload}) async {
    final String? deviceToken = _authDao.deviceToken.value;
    log('${_authDao.deviceToken.value}', name: 'auth repo device token');

    try {
      final user = await _remoteDS.login(
        payload: payload.copyWith(
          deviceToken: deviceToken
        )
      );

      await _authDao.user.setValue(jsonEncode(user));

      log('$user', name: 'auth-repo');
      return user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  AuthDTO? get user {
    try {
      final userStr = _authDao.user.value;

      if (userStr != null) {
        // log(userStr, name: 'user in auth repo');

        return AuthDTO.fromJson(
          jsonDecode(userStr),
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  @override
  Future<BasicResponse> logout() async {
    try {
      final user = await _remoteDS.logout();
      return user;
    } catch (e) {
      rethrow;
    }
  }
}
