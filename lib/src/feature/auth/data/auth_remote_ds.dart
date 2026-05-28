import 'package:golub/src/core/rest_client/models/basic_response.dart';
import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/core/utils/talker_logger_util.dart';
import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

abstract interface class IAuthRemoteDS {
  // login
  Future<AuthDTO> login({required UserPayload payload});

  // logout
  Future<BasicResponse> logout();
}

class AuthRemoteDSImpl implements IAuthRemoteDS {
  const AuthRemoteDSImpl({
    required this.restClient,
  });
  final IRestClient restClient;

  @override
  Future<AuthDTO> login({
    required UserPayload payload,
  }) async {
    try {
      // Based on Postman: POST api/auth/login
      final Map<String, dynamic> response = await restClient.post(
        '/login',
        body: payload.toJson(),
      );

      return AuthDTO.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#login - $e', e, st);
      rethrow;
    }
  }

  
  @override
  Future<BasicResponse> logout() async {
    try {
      // Based on Postman: POST api/auth/logout
      final Map<String, dynamic> response = await restClient.post(
        '/auth/logout',
        body: {}
      );

      return BasicResponse.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#logout - $e', e, st);
      rethrow;
    }
  }
}
