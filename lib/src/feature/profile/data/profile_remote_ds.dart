import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/profile/models/document_dto.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:golub/src/core/rest_client/models/basic_response.dart';
import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/core/utils/talker_logger_util.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

abstract interface class IProfileRemoteDS {
  // profile data
  Future<UserDTO> profileData();

  // edit profile
  Future<UserDTO> editAccount({
    required UserPayload userPayload,
    XFile? avatar,
  });

  // delete account
  Future<BasicResponse> deleteAccount();

  // Change Password
  Future<BasicResponse> changePassword(UserPayload userPayload);

  Future<BasicResponse> logOut();

  // Настройки уведомлений
  Future<bool> getNotificationSettings();
  Future<void> updateNotificationSettings(bool enabled);
  // Получить документы
  Future<List<DocumentDTO>> getDocuments();
}

class ProfileRemoteDSImpl implements IProfileRemoteDS {
  const ProfileRemoteDSImpl({
    required this.restClient,
  });
  final IRestClient restClient;

  @override
  Future<UserDTO> profileData() async {
    try {
      // Based on Postman: GET api/profile
      final Map<String, dynamic> response = await restClient.get(
        '/profile',
        queryParams: {},
      );

      // Handle response structure: {"status_code": 200, "message": "...", "data": {...}}
      if (response.containsKey('data') && response['data'] != null) {
        return UserDTO.fromJson(response['data'] as Map<String, dynamic>);
      }
      return UserDTO.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getProfile - $e', e, st);
      rethrow;
    }
  }


  @override
  Future<BasicResponse> deleteAccount() async {
    try {
      final Map<String, dynamic> response = await restClient.post(
        '/user/delete',
        body: {
          "confirm": true
        }
      );

      return BasicResponse.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#deleteAccount - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<BasicResponse> changePassword(UserPayload payload) async {
    try {
      final Map<String, dynamic> response = await restClient.put(
        '/auth/password/change',
        body: payload,
      );

      return BasicResponse.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#changePassword - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<UserDTO> editAccount({
    required UserPayload userPayload,
    XFile? avatar,
  }) async {
    try {
      final Map<String, dynamic> payloadMap = userPayload.toJson();

      final FormData formData = FormData.fromMap(payloadMap);
      if (avatar != null) {
        formData.files.add(
          MapEntry('photo', await MultipartFile.fromFile(
            avatar.path,
            filename: avatar.name,
          )),
        );
      }

      // Based on Postman: POST api/profile (multipart/form-data)
      final Map<String, dynamic> response = await restClient.put(
        '/profile',
        body: formData,
      );
      if (response.containsKey('data') && response['data'] != null) {
        return UserDTO.fromJson(response['data'] as Map<String, dynamic>);
      }
      return UserDTO.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#editAccount - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<BasicResponse> logOut() async {
    try {
      // Based on Postman: POST api/auth/logout
      final Map<String, dynamic> response =
          await restClient.post('/auth/logout', body: null);

      return BasicResponse.fromJson(response);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#logout - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<bool> getNotificationSettings() async {
    try {
      final Map<String, dynamic> response = await restClient.get('/push-notification-tokens/settings');
      if (response.containsKey('data')) {
        return response['data']['push_notifications_enabled'] as bool;
      }
      return response['push_notifications_enabled'] as bool;
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getNotificationSettings - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<void> updateNotificationSettings(bool enabled) async {
    try {
      await restClient.patch(
        '/push-notification-tokens/settings',
        body: {'enabled': enabled},
      );
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#updateNotificationSettings - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<List<DocumentDTO>> getDocuments() async {
    try {
      final Map<String, dynamic> response = await restClient.get(
        '/documents', 
      ); 
      final list = response['data'] as List;

      return list.map((json) => DocumentDTO.fromJson(json)).toList();
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getDocuments - $e', e, st);
      rethrow;
    }
  }

}
