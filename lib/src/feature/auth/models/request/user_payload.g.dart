// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPayloadImpl _$$UserPayloadImplFromJson(Map<String, dynamic> json) =>
    _$UserPayloadImpl(
      username: json['username'] as String?,
      password: json['password'] as String?,
      code: json['code'] as String?,
      deviceToken: json['deviceToken'] as String?,
      hash: json['hash'] as String?,
      passwordConfirmation: json['password_confirmation'] as String?,
    );

Map<String, dynamic> _$$UserPayloadImplToJson(_$UserPayloadImpl instance) =>
    <String, dynamic>{
      if (instance.username case final value?) 'username': value,
      if (instance.password case final value?) 'password': value,
      if (instance.code case final value?) 'code': value,
      if (instance.deviceToken case final value?) 'deviceToken': value,
      if (instance.hash case final value?) 'hash': value,
      if (instance.passwordConfirmation case final value?)
        'password_confirmation': value,
    };
