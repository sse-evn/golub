import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/profile/models/document_dto.dart';
import 'package:image_picker/image_picker.dart';
import 'package:golub/src/core/rest_client/models/basic_response.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';
import 'package:golub/src/feature/profile/data/profile_remote_ds.dart';

abstract interface class IProfileRepository {
  // profile data
  Future<UserDTO> profileData();

  // edit profile
  Future<UserDTO> editAccount({
    required UserPayload userPayload,
    XFile? avatar,
  });

  // Change Password
  Future<BasicResponse> changePassword(UserPayload userPayload);

  // delete account
  Future<BasicResponse> deleteAccount();

  Future<BasicResponse> logout();

  // Настройки уведомлений
  Future<bool> getNotificationSettings();
  Future<void> updateNotificationSettings(bool enabled);

  // Получить документы
  Future<List<DocumentDTO>> getDocuments();
}

class ProfileRepositoryImpl implements IProfileRepository {
  const ProfileRepositoryImpl({
    required IProfileRemoteDS remoteDS,
  }) : _remoteDS = remoteDS;
  final IProfileRemoteDS _remoteDS;

  @override
  Future<UserDTO> profileData() async {
    try {
      final user = await _remoteDS.profileData();
      // await _authDao.user.setValue(jsonEncode(user.toJson()));
      // log(name: 'profile repo', '${_authDao.user.value}');
      return user;
    } catch (e) {
      rethrow;
    }
  }

  //  @override
  // Future<BasicResponse> logOut() async => _client.execute(
  //     route:  AuthApi.logout(), responseType: BasicResponse());

  @override
  Future<BasicResponse> deleteAccount() async {
    try {
      return await _remoteDS.deleteAccount();
    } catch (e) {
      rethrow;
    }
  }


  @override
  Future<BasicResponse> changePassword(UserPayload payload) async {
    try {
      return await _remoteDS.changePassword(payload);
    } catch (e) {
      rethrow;
    }
  }


  @override
  Future<UserDTO> editAccount({
    required UserPayload userPayload,
    XFile? avatar,
  }) async {
    try {
      final user =
          await _remoteDS.editAccount(userPayload: userPayload, avatar: avatar);
      // await _authDao.user.setValue(jsonEncode(user.toJson()));
      return user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse> logout() async {
    try {
      return await _remoteDS.logOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> getNotificationSettings() async {
    try {
      return await _remoteDS.getNotificationSettings();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateNotificationSettings(bool enabled) async {
    try {
      return await _remoteDS.updateNotificationSettings(enabled);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<DocumentDTO>> getDocuments() async {
    try {
      return await _remoteDS.getDocuments();
    } catch (e) {
      rethrow;
    }
  }
}
