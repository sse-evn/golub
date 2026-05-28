// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthDTOImpl _$$AuthDTOImplFromJson(Map<String, dynamic> json) =>
    _$AuthDTOImpl(
      token: json['token'] as String?,
      user: json['user'] == null
          ? null
          : UserDTO.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AuthDTOImplToJson(_$AuthDTOImpl instance) =>
    <String, dynamic>{
      if (instance.token case final value?) 'token': value,
      if (instance.user case final value?) 'user': value,
    };

_$UserDTOImpl _$$UserDTOImplFromJson(Map<String, dynamic> json) =>
    _$UserDTOImpl(
      id: (json['id'] as num?)?.toInt(),
      username: json['username'] as String?,
      displayName: json['display_name'] as String?,
      bio: json['bio'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      fcmToken: json['fcm_token'] as String?,
      isVerified: json['is_verified'] as bool?,
      verifiedAt: json['verified_at'] as String?,
      isOnline: json['is_online'] as bool?,
      lastSeen: json['last_seen'] as String?,
    );

Map<String, dynamic> _$$UserDTOImplToJson(_$UserDTOImpl instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.username case final value?) 'username': value,
      if (instance.displayName case final value?) 'display_name': value,
      if (instance.bio case final value?) 'bio': value,
      if (instance.avatarUrl case final value?) 'avatar_url': value,
      if (instance.fcmToken case final value?) 'fcm_token': value,
      if (instance.isVerified case final value?) 'is_verified': value,
      if (instance.verifiedAt case final value?) 'verified_at': value,
      if (instance.isOnline case final value?) 'is_online': value,
      if (instance.lastSeen case final value?) 'last_seen': value,
    };
