// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'webrtc_signaling_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WebRTCSignalingDTO _$WebRTCSignalingDTOFromJson(Map<String, dynamic> json) {
  return _WebRTCSignalingDTO.fromJson(json);
}

/// @nodoc
mixin _$WebRTCSignalingDTO {
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversation_id')
  int get conversationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_user_id')
  int get fromUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_user_id')
  int get toUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sdp', includeIfNull: false)
  String? get sdp => throw _privateConstructorUsedError;
  @JsonKey(name: 'candidate', includeIfNull: false)
  String? get candidate => throw _privateConstructorUsedError;
  @JsonKey(name: 'sdp_mid', includeIfNull: false)
  String? get sdpMid => throw _privateConstructorUsedError;
  @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
  int? get sdpMLineIndex => throw _privateConstructorUsedError;

  /// Serializes this WebRTCSignalingDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WebRTCSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WebRTCSignalingDTOCopyWith<WebRTCSignalingDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebRTCSignalingDTOCopyWith<$Res> {
  factory $WebRTCSignalingDTOCopyWith(
          WebRTCSignalingDTO value, $Res Function(WebRTCSignalingDTO) then) =
      _$WebRTCSignalingDTOCopyWithImpl<$Res, WebRTCSignalingDTO>;
  @useResult
  $Res call(
      {String type,
      @JsonKey(name: 'conversation_id') int conversationId,
      @JsonKey(name: 'from_user_id') int fromUserId,
      @JsonKey(name: 'to_user_id') int toUserId,
      @JsonKey(name: 'sdp', includeIfNull: false) String? sdp,
      @JsonKey(name: 'candidate', includeIfNull: false) String? candidate,
      @JsonKey(name: 'sdp_mid', includeIfNull: false) String? sdpMid,
      @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
      int? sdpMLineIndex});
}

/// @nodoc
class _$WebRTCSignalingDTOCopyWithImpl<$Res, $Val extends WebRTCSignalingDTO>
    implements $WebRTCSignalingDTOCopyWith<$Res> {
  _$WebRTCSignalingDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WebRTCSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? conversationId = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? sdp = freezed,
    Object? candidate = freezed,
    Object? sdpMid = freezed,
    Object? sdpMLineIndex = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      fromUserId: null == fromUserId
          ? _value.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as int,
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      sdp: freezed == sdp
          ? _value.sdp
          : sdp // ignore: cast_nullable_to_non_nullable
              as String?,
      candidate: freezed == candidate
          ? _value.candidate
          : candidate // ignore: cast_nullable_to_non_nullable
              as String?,
      sdpMid: freezed == sdpMid
          ? _value.sdpMid
          : sdpMid // ignore: cast_nullable_to_non_nullable
              as String?,
      sdpMLineIndex: freezed == sdpMLineIndex
          ? _value.sdpMLineIndex
          : sdpMLineIndex // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WebRTCSignalingDTOImplCopyWith<$Res>
    implements $WebRTCSignalingDTOCopyWith<$Res> {
  factory _$$WebRTCSignalingDTOImplCopyWith(_$WebRTCSignalingDTOImpl value,
          $Res Function(_$WebRTCSignalingDTOImpl) then) =
      __$$WebRTCSignalingDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      @JsonKey(name: 'conversation_id') int conversationId,
      @JsonKey(name: 'from_user_id') int fromUserId,
      @JsonKey(name: 'to_user_id') int toUserId,
      @JsonKey(name: 'sdp', includeIfNull: false) String? sdp,
      @JsonKey(name: 'candidate', includeIfNull: false) String? candidate,
      @JsonKey(name: 'sdp_mid', includeIfNull: false) String? sdpMid,
      @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
      int? sdpMLineIndex});
}

/// @nodoc
class __$$WebRTCSignalingDTOImplCopyWithImpl<$Res>
    extends _$WebRTCSignalingDTOCopyWithImpl<$Res, _$WebRTCSignalingDTOImpl>
    implements _$$WebRTCSignalingDTOImplCopyWith<$Res> {
  __$$WebRTCSignalingDTOImplCopyWithImpl(_$WebRTCSignalingDTOImpl _value,
      $Res Function(_$WebRTCSignalingDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of WebRTCSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? conversationId = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? sdp = freezed,
    Object? candidate = freezed,
    Object? sdpMid = freezed,
    Object? sdpMLineIndex = freezed,
  }) {
    return _then(_$WebRTCSignalingDTOImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      fromUserId: null == fromUserId
          ? _value.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as int,
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      sdp: freezed == sdp
          ? _value.sdp
          : sdp // ignore: cast_nullable_to_non_nullable
              as String?,
      candidate: freezed == candidate
          ? _value.candidate
          : candidate // ignore: cast_nullable_to_non_nullable
              as String?,
      sdpMid: freezed == sdpMid
          ? _value.sdpMid
          : sdpMid // ignore: cast_nullable_to_non_nullable
              as String?,
      sdpMLineIndex: freezed == sdpMLineIndex
          ? _value.sdpMLineIndex
          : sdpMLineIndex // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WebRTCSignalingDTOImpl implements _WebRTCSignalingDTO {
  const _$WebRTCSignalingDTOImpl(
      {required this.type,
      @JsonKey(name: 'conversation_id') required this.conversationId,
      @JsonKey(name: 'from_user_id') required this.fromUserId,
      @JsonKey(name: 'to_user_id') required this.toUserId,
      @JsonKey(name: 'sdp', includeIfNull: false) this.sdp,
      @JsonKey(name: 'candidate', includeIfNull: false) this.candidate,
      @JsonKey(name: 'sdp_mid', includeIfNull: false) this.sdpMid,
      @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
      this.sdpMLineIndex});

  factory _$WebRTCSignalingDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$WebRTCSignalingDTOImplFromJson(json);

  @override
  final String type;
  @override
  @JsonKey(name: 'conversation_id')
  final int conversationId;
  @override
  @JsonKey(name: 'from_user_id')
  final int fromUserId;
  @override
  @JsonKey(name: 'to_user_id')
  final int toUserId;
  @override
  @JsonKey(name: 'sdp', includeIfNull: false)
  final String? sdp;
  @override
  @JsonKey(name: 'candidate', includeIfNull: false)
  final String? candidate;
  @override
  @JsonKey(name: 'sdp_mid', includeIfNull: false)
  final String? sdpMid;
  @override
  @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
  final int? sdpMLineIndex;

  @override
  String toString() {
    return 'WebRTCSignalingDTO(type: $type, conversationId: $conversationId, fromUserId: $fromUserId, toUserId: $toUserId, sdp: $sdp, candidate: $candidate, sdpMid: $sdpMid, sdpMLineIndex: $sdpMLineIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebRTCSignalingDTOImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.fromUserId, fromUserId) ||
                other.fromUserId == fromUserId) &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.sdp, sdp) || other.sdp == sdp) &&
            (identical(other.candidate, candidate) ||
                other.candidate == candidate) &&
            (identical(other.sdpMid, sdpMid) || other.sdpMid == sdpMid) &&
            (identical(other.sdpMLineIndex, sdpMLineIndex) ||
                other.sdpMLineIndex == sdpMLineIndex));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, conversationId, fromUserId,
      toUserId, sdp, candidate, sdpMid, sdpMLineIndex);

  /// Create a copy of WebRTCSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WebRTCSignalingDTOImplCopyWith<_$WebRTCSignalingDTOImpl> get copyWith =>
      __$$WebRTCSignalingDTOImplCopyWithImpl<_$WebRTCSignalingDTOImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WebRTCSignalingDTOImplToJson(
      this,
    );
  }
}

abstract class _WebRTCSignalingDTO implements WebRTCSignalingDTO {
  const factory _WebRTCSignalingDTO(
      {required final String type,
      @JsonKey(name: 'conversation_id') required final int conversationId,
      @JsonKey(name: 'from_user_id') required final int fromUserId,
      @JsonKey(name: 'to_user_id') required final int toUserId,
      @JsonKey(name: 'sdp', includeIfNull: false) final String? sdp,
      @JsonKey(name: 'candidate', includeIfNull: false) final String? candidate,
      @JsonKey(name: 'sdp_mid', includeIfNull: false) final String? sdpMid,
      @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
      final int? sdpMLineIndex}) = _$WebRTCSignalingDTOImpl;

  factory _WebRTCSignalingDTO.fromJson(Map<String, dynamic> json) =
      _$WebRTCSignalingDTOImpl.fromJson;

  @override
  String get type;
  @override
  @JsonKey(name: 'conversation_id')
  int get conversationId;
  @override
  @JsonKey(name: 'from_user_id')
  int get fromUserId;
  @override
  @JsonKey(name: 'to_user_id')
  int get toUserId;
  @override
  @JsonKey(name: 'sdp', includeIfNull: false)
  String? get sdp;
  @override
  @JsonKey(name: 'candidate', includeIfNull: false)
  String? get candidate;
  @override
  @JsonKey(name: 'sdp_mid', includeIfNull: false)
  String? get sdpMid;
  @override
  @JsonKey(name: 'sdp_mline_index', includeIfNull: false)
  int? get sdpMLineIndex;

  /// Create a copy of WebRTCSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WebRTCSignalingDTOImplCopyWith<_$WebRTCSignalingDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
