// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';


@freezed
class AuthDTO with _$AuthDTO {
  const factory AuthDTO({
    @JsonKey(name: 'token', includeIfNull: false) String? token,
    @JsonKey(name: 'user', includeIfNull: false) UserDTO? user,
  }) = _AuthDTO;

  factory AuthDTO.fromJson(Map<String, dynamic> json) => _$AuthDTOFromJson(json);
}

@freezed
class UserDTO with _$UserDTO {
  const factory UserDTO({
    @JsonKey(name: 'id', includeIfNull: false) int? id,
    @JsonKey(name: 'username', includeIfNull: false) String? username,
    @JsonKey(name: 'display_name', includeIfNull: false) String? displayName,
    @JsonKey(name: 'bio', includeIfNull: false) String? bio,
    @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
    @JsonKey(name: 'fcm_token', includeIfNull: false) String? fcmToken,
    @JsonKey(name: 'is_verified', includeIfNull: false) bool? isVerified,
    @JsonKey(name: 'verified_at', includeIfNull: false) String? verifiedAt,
    @JsonKey(name: 'is_online', includeIfNull: false) bool? isOnline,
    @JsonKey(name: 'last_seen', includeIfNull: false) String? lastSeen,
  }) = _UserDTO;

  factory UserDTO.fromJson(Map<String, dynamic> json) => _$UserDTOFromJson(json);
}