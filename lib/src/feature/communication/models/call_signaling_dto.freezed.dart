// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_signaling_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CallSignalingDTO _$CallSignalingDTOFromJson(Map<String, dynamic> json) {
  return _CallSignalingDTO.fromJson(json);
}

/// @nodoc
mixin _$CallSignalingDTO {
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversation_id')
  int get conversationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_user_id')
  int get fromUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_user_id')
  int get toUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_video', includeIfNull: false)
  bool? get hasVideo => throw _privateConstructorUsedError;
  @JsonKey(name: 'reason', includeIfNull: false)
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this CallSignalingDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CallSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CallSignalingDTOCopyWith<CallSignalingDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CallSignalingDTOCopyWith<$Res> {
  factory $CallSignalingDTOCopyWith(
          CallSignalingDTO value, $Res Function(CallSignalingDTO) then) =
      _$CallSignalingDTOCopyWithImpl<$Res, CallSignalingDTO>;
  @useResult
  $Res call(
      {String type,
      @JsonKey(name: 'conversation_id') int conversationId,
      @JsonKey(name: 'from_user_id') int fromUserId,
      @JsonKey(name: 'to_user_id') int toUserId,
      @JsonKey(name: 'has_video', includeIfNull: false) bool? hasVideo,
      @JsonKey(name: 'reason', includeIfNull: false) String? reason});
}

/// @nodoc
class _$CallSignalingDTOCopyWithImpl<$Res, $Val extends CallSignalingDTO>
    implements $CallSignalingDTOCopyWith<$Res> {
  _$CallSignalingDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CallSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? conversationId = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? hasVideo = freezed,
    Object? reason = freezed,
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
      hasVideo: freezed == hasVideo
          ? _value.hasVideo
          : hasVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CallSignalingDTOImplCopyWith<$Res>
    implements $CallSignalingDTOCopyWith<$Res> {
  factory _$$CallSignalingDTOImplCopyWith(_$CallSignalingDTOImpl value,
          $Res Function(_$CallSignalingDTOImpl) then) =
      __$$CallSignalingDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      @JsonKey(name: 'conversation_id') int conversationId,
      @JsonKey(name: 'from_user_id') int fromUserId,
      @JsonKey(name: 'to_user_id') int toUserId,
      @JsonKey(name: 'has_video', includeIfNull: false) bool? hasVideo,
      @JsonKey(name: 'reason', includeIfNull: false) String? reason});
}

/// @nodoc
class __$$CallSignalingDTOImplCopyWithImpl<$Res>
    extends _$CallSignalingDTOCopyWithImpl<$Res, _$CallSignalingDTOImpl>
    implements _$$CallSignalingDTOImplCopyWith<$Res> {
  __$$CallSignalingDTOImplCopyWithImpl(_$CallSignalingDTOImpl _value,
      $Res Function(_$CallSignalingDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of CallSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? conversationId = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? hasVideo = freezed,
    Object? reason = freezed,
  }) {
    return _then(_$CallSignalingDTOImpl(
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
      hasVideo: freezed == hasVideo
          ? _value.hasVideo
          : hasVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CallSignalingDTOImpl implements _CallSignalingDTO {
  const _$CallSignalingDTOImpl(
      {required this.type,
      @JsonKey(name: 'conversation_id') required this.conversationId,
      @JsonKey(name: 'from_user_id') required this.fromUserId,
      @JsonKey(name: 'to_user_id') required this.toUserId,
      @JsonKey(name: 'has_video', includeIfNull: false) this.hasVideo,
      @JsonKey(name: 'reason', includeIfNull: false) this.reason});

  factory _$CallSignalingDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$CallSignalingDTOImplFromJson(json);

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
  @JsonKey(name: 'has_video', includeIfNull: false)
  final bool? hasVideo;
  @override
  @JsonKey(name: 'reason', includeIfNull: false)
  final String? reason;

  @override
  String toString() {
    return 'CallSignalingDTO(type: $type, conversationId: $conversationId, fromUserId: $fromUserId, toUserId: $toUserId, hasVideo: $hasVideo, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CallSignalingDTOImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.fromUserId, fromUserId) ||
                other.fromUserId == fromUserId) &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.hasVideo, hasVideo) ||
                other.hasVideo == hasVideo) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, conversationId, fromUserId,
      toUserId, hasVideo, reason);

  /// Create a copy of CallSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CallSignalingDTOImplCopyWith<_$CallSignalingDTOImpl> get copyWith =>
      __$$CallSignalingDTOImplCopyWithImpl<_$CallSignalingDTOImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CallSignalingDTOImplToJson(
      this,
    );
  }
}

abstract class _CallSignalingDTO implements CallSignalingDTO {
  const factory _CallSignalingDTO(
      {required final String type,
      @JsonKey(name: 'conversation_id') required final int conversationId,
      @JsonKey(name: 'from_user_id') required final int fromUserId,
      @JsonKey(name: 'to_user_id') required final int toUserId,
      @JsonKey(name: 'has_video', includeIfNull: false) final bool? hasVideo,
      @JsonKey(name: 'reason', includeIfNull: false)
      final String? reason}) = _$CallSignalingDTOImpl;

  factory _CallSignalingDTO.fromJson(Map<String, dynamic> json) =
      _$CallSignalingDTOImpl.fromJson;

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
  @JsonKey(name: 'has_video', includeIfNull: false)
  bool? get hasVideo;
  @override
  @JsonKey(name: 'reason', includeIfNull: false)
  String? get reason;

  /// Create a copy of CallSignalingDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CallSignalingDTOImplCopyWith<_$CallSignalingDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
