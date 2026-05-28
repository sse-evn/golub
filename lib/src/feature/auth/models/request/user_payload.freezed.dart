// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserPayload _$UserPayloadFromJson(Map<String, dynamic> json) {
  return _UserPayload.fromJson(json);
}

/// @nodoc
mixin _$UserPayload {
  @JsonKey(name: 'username', includeIfNull: false)
  String? get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'password', includeIfNull: false)
  String? get password => throw _privateConstructorUsedError;
  @JsonKey(name: 'code', includeIfNull: false)
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'deviceToken', includeIfNull: false)
  String? get deviceToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'hash', includeIfNull: false)
  String? get hash => throw _privateConstructorUsedError;
  @JsonKey(name: 'password_confirmation', includeIfNull: false)
  String? get passwordConfirmation => throw _privateConstructorUsedError;

  /// Serializes this UserPayload to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPayloadCopyWith<UserPayload> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPayloadCopyWith<$Res> {
  factory $UserPayloadCopyWith(
          UserPayload value, $Res Function(UserPayload) then) =
      _$UserPayloadCopyWithImpl<$Res, UserPayload>;
  @useResult
  $Res call(
      {@JsonKey(name: 'username', includeIfNull: false) String? username,
      @JsonKey(name: 'password', includeIfNull: false) String? password,
      @JsonKey(name: 'code', includeIfNull: false) String? code,
      @JsonKey(name: 'deviceToken', includeIfNull: false) String? deviceToken,
      @JsonKey(name: 'hash', includeIfNull: false) String? hash,
      @JsonKey(name: 'password_confirmation', includeIfNull: false)
      String? passwordConfirmation});
}

/// @nodoc
class _$UserPayloadCopyWithImpl<$Res, $Val extends UserPayload>
    implements $UserPayloadCopyWith<$Res> {
  _$UserPayloadCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? password = freezed,
    Object? code = freezed,
    Object? deviceToken = freezed,
    Object? hash = freezed,
    Object? passwordConfirmation = freezed,
  }) {
    return _then(_value.copyWith(
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _value.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      hash: freezed == hash
          ? _value.hash
          : hash // ignore: cast_nullable_to_non_nullable
              as String?,
      passwordConfirmation: freezed == passwordConfirmation
          ? _value.passwordConfirmation
          : passwordConfirmation // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserPayloadImplCopyWith<$Res>
    implements $UserPayloadCopyWith<$Res> {
  factory _$$UserPayloadImplCopyWith(
          _$UserPayloadImpl value, $Res Function(_$UserPayloadImpl) then) =
      __$$UserPayloadImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'username', includeIfNull: false) String? username,
      @JsonKey(name: 'password', includeIfNull: false) String? password,
      @JsonKey(name: 'code', includeIfNull: false) String? code,
      @JsonKey(name: 'deviceToken', includeIfNull: false) String? deviceToken,
      @JsonKey(name: 'hash', includeIfNull: false) String? hash,
      @JsonKey(name: 'password_confirmation', includeIfNull: false)
      String? passwordConfirmation});
}

/// @nodoc
class __$$UserPayloadImplCopyWithImpl<$Res>
    extends _$UserPayloadCopyWithImpl<$Res, _$UserPayloadImpl>
    implements _$$UserPayloadImplCopyWith<$Res> {
  __$$UserPayloadImplCopyWithImpl(
      _$UserPayloadImpl _value, $Res Function(_$UserPayloadImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? password = freezed,
    Object? code = freezed,
    Object? deviceToken = freezed,
    Object? hash = freezed,
    Object? passwordConfirmation = freezed,
  }) {
    return _then(_$UserPayloadImpl(
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _value.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      hash: freezed == hash
          ? _value.hash
          : hash // ignore: cast_nullable_to_non_nullable
              as String?,
      passwordConfirmation: freezed == passwordConfirmation
          ? _value.passwordConfirmation
          : passwordConfirmation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPayloadImpl implements _UserPayload {
  const _$UserPayloadImpl(
      {@JsonKey(name: 'username', includeIfNull: false) this.username,
      @JsonKey(name: 'password', includeIfNull: false) this.password,
      @JsonKey(name: 'code', includeIfNull: false) this.code,
      @JsonKey(name: 'deviceToken', includeIfNull: false) this.deviceToken,
      @JsonKey(name: 'hash', includeIfNull: false) this.hash,
      @JsonKey(name: 'password_confirmation', includeIfNull: false)
      this.passwordConfirmation});

  factory _$UserPayloadImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPayloadImplFromJson(json);

  @override
  @JsonKey(name: 'username', includeIfNull: false)
  final String? username;
  @override
  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  @override
  @JsonKey(name: 'code', includeIfNull: false)
  final String? code;
  @override
  @JsonKey(name: 'deviceToken', includeIfNull: false)
  final String? deviceToken;
  @override
  @JsonKey(name: 'hash', includeIfNull: false)
  final String? hash;
  @override
  @JsonKey(name: 'password_confirmation', includeIfNull: false)
  final String? passwordConfirmation;

  @override
  String toString() {
    return 'UserPayload(username: $username, password: $password, code: $code, deviceToken: $deviceToken, hash: $hash, passwordConfirmation: $passwordConfirmation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPayloadImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.hash, hash) || other.hash == hash) &&
            (identical(other.passwordConfirmation, passwordConfirmation) ||
                other.passwordConfirmation == passwordConfirmation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username, password, code,
      deviceToken, hash, passwordConfirmation);

  /// Create a copy of UserPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPayloadImplCopyWith<_$UserPayloadImpl> get copyWith =>
      __$$UserPayloadImplCopyWithImpl<_$UserPayloadImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPayloadImplToJson(
      this,
    );
  }
}

abstract class _UserPayload implements UserPayload {
  const factory _UserPayload(
      {@JsonKey(name: 'username', includeIfNull: false) final String? username,
      @JsonKey(name: 'password', includeIfNull: false) final String? password,
      @JsonKey(name: 'code', includeIfNull: false) final String? code,
      @JsonKey(name: 'deviceToken', includeIfNull: false)
      final String? deviceToken,
      @JsonKey(name: 'hash', includeIfNull: false) final String? hash,
      @JsonKey(name: 'password_confirmation', includeIfNull: false)
      final String? passwordConfirmation}) = _$UserPayloadImpl;

  factory _UserPayload.fromJson(Map<String, dynamic> json) =
      _$UserPayloadImpl.fromJson;

  @override
  @JsonKey(name: 'username', includeIfNull: false)
  String? get username;
  @override
  @JsonKey(name: 'password', includeIfNull: false)
  String? get password;
  @override
  @JsonKey(name: 'code', includeIfNull: false)
  String? get code;
  @override
  @JsonKey(name: 'deviceToken', includeIfNull: false)
  String? get deviceToken;
  @override
  @JsonKey(name: 'hash', includeIfNull: false)
  String? get hash;
  @override
  @JsonKey(name: 'password_confirmation', includeIfNull: false)
  String? get passwordConfirmation;

  /// Create a copy of UserPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPayloadImplCopyWith<_$UserPayloadImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
