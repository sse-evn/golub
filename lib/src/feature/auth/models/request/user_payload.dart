// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_payload.freezed.dart';
part 'user_payload.g.dart';

@freezed
class UserPayload with _$UserPayload {
  const factory UserPayload({
    @JsonKey(name: 'username', includeIfNull: false) String? username,
    @JsonKey(name: 'password', includeIfNull: false) String? password,

    @JsonKey(name: 'code', includeIfNull: false) String? code,
    @JsonKey(name: 'deviceToken', includeIfNull: false) String? deviceToken,

    @JsonKey(name: 'hash', includeIfNull: false) String? hash,
    @JsonKey(name: 'password_confirmation', includeIfNull: false) String? passwordConfirmation,

  }) = _UserPayload;

  factory UserPayload.fromJson(Map<String, dynamic> json) =>
      _$UserPayloadFromJson(json);
}
