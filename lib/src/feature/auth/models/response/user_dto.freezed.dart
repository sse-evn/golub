// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthDTO _$AuthDTOFromJson(Map<String, dynamic> json) {
  return _AuthDTO.fromJson(json);
}

/// @nodoc
mixin _$AuthDTO {
  @JsonKey(name: 'token', includeIfNull: false)
  String? get token => throw _privateConstructorUsedError;
  @JsonKey(name: 'user', includeIfNull: false)
  UserDTO? get user => throw _privateConstructorUsedError;

  /// Serializes this AuthDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthDTOCopyWith<AuthDTO> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthDTOCopyWith<$Res> {
  factory $AuthDTOCopyWith(AuthDTO value, $Res Function(AuthDTO) then) =
      _$AuthDTOCopyWithImpl<$Res, AuthDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'token', includeIfNull: false) String? token,
      @JsonKey(name: 'user', includeIfNull: false) UserDTO? user});

  $UserDTOCopyWith<$Res>? get user;
}

/// @nodoc
class _$AuthDTOCopyWithImpl<$Res, $Val extends AuthDTO>
    implements $AuthDTOCopyWith<$Res> {
  _$AuthDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = freezed,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserDTO?,
    ) as $Val);
  }

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDTOCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserDTOCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthDTOImplCopyWith<$Res> implements $AuthDTOCopyWith<$Res> {
  factory _$$AuthDTOImplCopyWith(
          _$AuthDTOImpl value, $Res Function(_$AuthDTOImpl) then) =
      __$$AuthDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'token', includeIfNull: false) String? token,
      @JsonKey(name: 'user', includeIfNull: false) UserDTO? user});

  @override
  $UserDTOCopyWith<$Res>? get user;
}

/// @nodoc
class __$$AuthDTOImplCopyWithImpl<$Res>
    extends _$AuthDTOCopyWithImpl<$Res, _$AuthDTOImpl>
    implements _$$AuthDTOImplCopyWith<$Res> {
  __$$AuthDTOImplCopyWithImpl(
      _$AuthDTOImpl _value, $Res Function(_$AuthDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = freezed,
    Object? user = freezed,
  }) {
    return _then(_$AuthDTOImpl(
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserDTO?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthDTOImpl implements _AuthDTO {
  const _$AuthDTOImpl(
      {@JsonKey(name: 'token', includeIfNull: false) this.token,
      @JsonKey(name: 'user', includeIfNull: false) this.user});

  factory _$AuthDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthDTOImplFromJson(json);

  @override
  @JsonKey(name: 'token', includeIfNull: false)
  final String? token;
  @override
  @JsonKey(name: 'user', includeIfNull: false)
  final UserDTO? user;

  @override
  String toString() {
    return 'AuthDTO(token: $token, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthDTOImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, user);

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthDTOImplCopyWith<_$AuthDTOImpl> get copyWith =>
      __$$AuthDTOImplCopyWithImpl<_$AuthDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthDTOImplToJson(
      this,
    );
  }
}

abstract class _AuthDTO implements AuthDTO {
  const factory _AuthDTO(
          {@JsonKey(name: 'token', includeIfNull: false) final String? token,
          @JsonKey(name: 'user', includeIfNull: false) final UserDTO? user}) =
      _$AuthDTOImpl;

  factory _AuthDTO.fromJson(Map<String, dynamic> json) = _$AuthDTOImpl.fromJson;

  @override
  @JsonKey(name: 'token', includeIfNull: false)
  String? get token;
  @override
  @JsonKey(name: 'user', includeIfNull: false)
  UserDTO? get user;

  /// Create a copy of AuthDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthDTOImplCopyWith<_$AuthDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserDTO _$UserDTOFromJson(Map<String, dynamic> json) {
  return _UserDTO.fromJson(json);
}

/// @nodoc
mixin _$UserDTO {
  @JsonKey(name: 'id', includeIfNull: false)
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'username', includeIfNull: false)
  String? get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name', includeIfNull: false)
  String? get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'bio', includeIfNull: false)
  String? get bio => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'fcm_token', includeIfNull: false)
  String? get fcmToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified', includeIfNull: false)
  bool? get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'verified_at', includeIfNull: false)
  String? get verifiedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_online', includeIfNull: false)
  bool? get isOnline => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_seen', includeIfNull: false)
  String? get lastSeen => throw _privateConstructorUsedError;

  /// Serializes this UserDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserDTOCopyWith<UserDTO> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserDTOCopyWith<$Res> {
  factory $UserDTOCopyWith(UserDTO value, $Res Function(UserDTO) then) =
      _$UserDTOCopyWithImpl<$Res, UserDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id', includeIfNull: false) int? id,
      @JsonKey(name: 'username', includeIfNull: false) String? username,
      @JsonKey(name: 'display_name', includeIfNull: false) String? displayName,
      @JsonKey(name: 'bio', includeIfNull: false) String? bio,
      @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
      @JsonKey(name: 'fcm_token', includeIfNull: false) String? fcmToken,
      @JsonKey(name: 'is_verified', includeIfNull: false) bool? isVerified,
      @JsonKey(name: 'verified_at', includeIfNull: false) String? verifiedAt,
      @JsonKey(name: 'is_online', includeIfNull: false) bool? isOnline,
      @JsonKey(name: 'last_seen', includeIfNull: false) String? lastSeen});
}

/// @nodoc
class _$UserDTOCopyWithImpl<$Res, $Val extends UserDTO>
    implements $UserDTOCopyWith<$Res> {
  _$UserDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? username = freezed,
    Object? displayName = freezed,
    Object? bio = freezed,
    Object? avatarUrl = freezed,
    Object? fcmToken = freezed,
    Object? isVerified = freezed,
    Object? verifiedAt = freezed,
    Object? isOnline = freezed,
    Object? lastSeen = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      fcmToken: freezed == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      verifiedAt: freezed == verifiedAt
          ? _value.verifiedAt
          : verifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: freezed == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastSeen: freezed == lastSeen
          ? _value.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserDTOImplCopyWith<$Res> implements $UserDTOCopyWith<$Res> {
  factory _$$UserDTOImplCopyWith(
          _$UserDTOImpl value, $Res Function(_$UserDTOImpl) then) =
      __$$UserDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id', includeIfNull: false) int? id,
      @JsonKey(name: 'username', includeIfNull: false) String? username,
      @JsonKey(name: 'display_name', includeIfNull: false) String? displayName,
      @JsonKey(name: 'bio', includeIfNull: false) String? bio,
      @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
      @JsonKey(name: 'fcm_token', includeIfNull: false) String? fcmToken,
      @JsonKey(name: 'is_verified', includeIfNull: false) bool? isVerified,
      @JsonKey(name: 'verified_at', includeIfNull: false) String? verifiedAt,
      @JsonKey(name: 'is_online', includeIfNull: false) bool? isOnline,
      @JsonKey(name: 'last_seen', includeIfNull: false) String? lastSeen});
}

/// @nodoc
class __$$UserDTOImplCopyWithImpl<$Res>
    extends _$UserDTOCopyWithImpl<$Res, _$UserDTOImpl>
    implements _$$UserDTOImplCopyWith<$Res> {
  __$$UserDTOImplCopyWithImpl(
      _$UserDTOImpl _value, $Res Function(_$UserDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? username = freezed,
    Object? displayName = freezed,
    Object? bio = freezed,
    Object? avatarUrl = freezed,
    Object? fcmToken = freezed,
    Object? isVerified = freezed,
    Object? verifiedAt = freezed,
    Object? isOnline = freezed,
    Object? lastSeen = freezed,
  }) {
    return _then(_$UserDTOImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      fcmToken: freezed == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      verifiedAt: freezed == verifiedAt
          ? _value.verifiedAt
          : verifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: freezed == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastSeen: freezed == lastSeen
          ? _value.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDTOImpl implements _UserDTO {
  const _$UserDTOImpl(
      {@JsonKey(name: 'id', includeIfNull: false) this.id,
      @JsonKey(name: 'username', includeIfNull: false) this.username,
      @JsonKey(name: 'display_name', includeIfNull: false) this.displayName,
      @JsonKey(name: 'bio', includeIfNull: false) this.bio,
      @JsonKey(name: 'avatar_url', includeIfNull: false) this.avatarUrl,
      @JsonKey(name: 'fcm_token', includeIfNull: false) this.fcmToken,
      @JsonKey(name: 'is_verified', includeIfNull: false) this.isVerified,
      @JsonKey(name: 'verified_at', includeIfNull: false) this.verifiedAt,
      @JsonKey(name: 'is_online', includeIfNull: false) this.isOnline,
      @JsonKey(name: 'last_seen', includeIfNull: false) this.lastSeen});

  factory _$UserDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDTOImplFromJson(json);

  @override
  @JsonKey(name: 'id', includeIfNull: false)
  final int? id;
  @override
  @JsonKey(name: 'username', includeIfNull: false)
  final String? username;
  @override
  @JsonKey(name: 'display_name', includeIfNull: false)
  final String? displayName;
  @override
  @JsonKey(name: 'bio', includeIfNull: false)
  final String? bio;
  @override
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  final String? avatarUrl;
  @override
  @JsonKey(name: 'fcm_token', includeIfNull: false)
  final String? fcmToken;
  @override
  @JsonKey(name: 'is_verified', includeIfNull: false)
  final bool? isVerified;
  @override
  @JsonKey(name: 'verified_at', includeIfNull: false)
  final String? verifiedAt;
  @override
  @JsonKey(name: 'is_online', includeIfNull: false)
  final bool? isOnline;
  @override
  @JsonKey(name: 'last_seen', includeIfNull: false)
  final String? lastSeen;

  @override
  String toString() {
    return 'UserDTO(id: $id, username: $username, displayName: $displayName, bio: $bio, avatarUrl: $avatarUrl, fcmToken: $fcmToken, isVerified: $isVerified, verifiedAt: $verifiedAt, isOnline: $isOnline, lastSeen: $lastSeen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.verifiedAt, verifiedAt) ||
                other.verifiedAt == verifiedAt) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, username, displayName, bio,
      avatarUrl, fcmToken, isVerified, verifiedAt, isOnline, lastSeen);

  /// Create a copy of UserDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDTOImplCopyWith<_$UserDTOImpl> get copyWith =>
      __$$UserDTOImplCopyWithImpl<_$UserDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDTOImplToJson(
      this,
    );
  }
}

abstract class _UserDTO implements UserDTO {
  const factory _UserDTO(
      {@JsonKey(name: 'id', includeIfNull: false) final int? id,
      @JsonKey(name: 'username', includeIfNull: false) final String? username,
      @JsonKey(name: 'display_name', includeIfNull: false)
      final String? displayName,
      @JsonKey(name: 'bio', includeIfNull: false) final String? bio,
      @JsonKey(name: 'avatar_url', includeIfNull: false)
      final String? avatarUrl,
      @JsonKey(name: 'fcm_token', includeIfNull: false) final String? fcmToken,
      @JsonKey(name: 'is_verified', includeIfNull: false)
      final bool? isVerified,
      @JsonKey(name: 'verified_at', includeIfNull: false)
      final String? verifiedAt,
      @JsonKey(name: 'is_online', includeIfNull: false) final bool? isOnline,
      @JsonKey(name: 'last_seen', includeIfNull: false)
      final String? lastSeen}) = _$UserDTOImpl;

  factory _UserDTO.fromJson(Map<String, dynamic> json) = _$UserDTOImpl.fromJson;

  @override
  @JsonKey(name: 'id', includeIfNull: false)
  int? get id;
  @override
  @JsonKey(name: 'username', includeIfNull: false)
  String? get username;
  @override
  @JsonKey(name: 'display_name', includeIfNull: false)
  String? get displayName;
  @override
  @JsonKey(name: 'bio', includeIfNull: false)
  String? get bio;
  @override
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  String? get avatarUrl;
  @override
  @JsonKey(name: 'fcm_token', includeIfNull: false)
  String? get fcmToken;
  @override
  @JsonKey(name: 'is_verified', includeIfNull: false)
  bool? get isVerified;
  @override
  @JsonKey(name: 'verified_at', includeIfNull: false)
  String? get verifiedAt;
  @override
  @JsonKey(name: 'is_online', includeIfNull: false)
  bool? get isOnline;
  @override
  @JsonKey(name: 'last_seen', includeIfNull: false)
  String? get lastSeen;

  /// Create a copy of UserDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserDTOImplCopyWith<_$UserDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
