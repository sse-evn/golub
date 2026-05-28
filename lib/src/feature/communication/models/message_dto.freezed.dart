// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageDTO _$MessageDTOFromJson(Map<String, dynamic> json) {
  return _MessageDTO.fromJson(json);
}

/// @nodoc
mixin _$MessageDTO {
  @JsonKey(name: 'id', includeIfNull: false)
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  int? get conversationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_id', includeIfNull: false)
  int? get senderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'text', includeIfNull: false)
  String? get text => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_url', includeIfNull: false)
  String? get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'voice_url', includeIfNull: false)
  String? get voiceUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_deleted', includeIfNull: false)
  bool? get isDeleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_edited', includeIfNull: false)
  bool? get isEdited => throw _privateConstructorUsedError;
  @JsonKey(name: 'reply_to_id', includeIfNull: false)
  int? get replyToId => throw _privateConstructorUsedError;
  @JsonKey(name: 'forwarded_from', includeIfNull: false)
  int? get forwardedFrom => throw _privateConstructorUsedError;
  @JsonKey(name: 'timestamp', includeIfNull: false)
  int? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_username', includeIfNull: false)
  String? get senderUsername => throw _privateConstructorUsedError;

  /// Serializes this MessageDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MessageDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageDTOCopyWith<MessageDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageDTOCopyWith<$Res> {
  factory $MessageDTOCopyWith(
          MessageDTO value, $Res Function(MessageDTO) then) =
      _$MessageDTOCopyWithImpl<$Res, MessageDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id', includeIfNull: false) int? id,
      @JsonKey(name: 'conversation_id', includeIfNull: false)
      int? conversationId,
      @JsonKey(name: 'sender_id', includeIfNull: false) int? senderId,
      @JsonKey(name: 'text', includeIfNull: false) String? text,
      @JsonKey(name: 'image_url', includeIfNull: false) String? imageUrl,
      @JsonKey(name: 'voice_url', includeIfNull: false) String? voiceUrl,
      @JsonKey(name: 'is_deleted', includeIfNull: false) bool? isDeleted,
      @JsonKey(name: 'is_edited', includeIfNull: false) bool? isEdited,
      @JsonKey(name: 'reply_to_id', includeIfNull: false) int? replyToId,
      @JsonKey(name: 'forwarded_from', includeIfNull: false) int? forwardedFrom,
      @JsonKey(name: 'timestamp', includeIfNull: false) int? timestamp,
      @JsonKey(name: 'sender_username', includeIfNull: false)
      String? senderUsername});
}

/// @nodoc
class _$MessageDTOCopyWithImpl<$Res, $Val extends MessageDTO>
    implements $MessageDTOCopyWith<$Res> {
  _$MessageDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessageDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? conversationId = freezed,
    Object? senderId = freezed,
    Object? text = freezed,
    Object? imageUrl = freezed,
    Object? voiceUrl = freezed,
    Object? isDeleted = freezed,
    Object? isEdited = freezed,
    Object? replyToId = freezed,
    Object? forwardedFrom = freezed,
    Object? timestamp = freezed,
    Object? senderUsername = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      conversationId: freezed == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      senderId: freezed == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceUrl: freezed == voiceUrl
          ? _value.voiceUrl
          : voiceUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEdited: freezed == isEdited
          ? _value.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool?,
      replyToId: freezed == replyToId
          ? _value.replyToId
          : replyToId // ignore: cast_nullable_to_non_nullable
              as int?,
      forwardedFrom: freezed == forwardedFrom
          ? _value.forwardedFrom
          : forwardedFrom // ignore: cast_nullable_to_non_nullable
              as int?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      senderUsername: freezed == senderUsername
          ? _value.senderUsername
          : senderUsername // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageDTOImplCopyWith<$Res>
    implements $MessageDTOCopyWith<$Res> {
  factory _$$MessageDTOImplCopyWith(
          _$MessageDTOImpl value, $Res Function(_$MessageDTOImpl) then) =
      __$$MessageDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id', includeIfNull: false) int? id,
      @JsonKey(name: 'conversation_id', includeIfNull: false)
      int? conversationId,
      @JsonKey(name: 'sender_id', includeIfNull: false) int? senderId,
      @JsonKey(name: 'text', includeIfNull: false) String? text,
      @JsonKey(name: 'image_url', includeIfNull: false) String? imageUrl,
      @JsonKey(name: 'voice_url', includeIfNull: false) String? voiceUrl,
      @JsonKey(name: 'is_deleted', includeIfNull: false) bool? isDeleted,
      @JsonKey(name: 'is_edited', includeIfNull: false) bool? isEdited,
      @JsonKey(name: 'reply_to_id', includeIfNull: false) int? replyToId,
      @JsonKey(name: 'forwarded_from', includeIfNull: false) int? forwardedFrom,
      @JsonKey(name: 'timestamp', includeIfNull: false) int? timestamp,
      @JsonKey(name: 'sender_username', includeIfNull: false)
      String? senderUsername});
}

/// @nodoc
class __$$MessageDTOImplCopyWithImpl<$Res>
    extends _$MessageDTOCopyWithImpl<$Res, _$MessageDTOImpl>
    implements _$$MessageDTOImplCopyWith<$Res> {
  __$$MessageDTOImplCopyWithImpl(
      _$MessageDTOImpl _value, $Res Function(_$MessageDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessageDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? conversationId = freezed,
    Object? senderId = freezed,
    Object? text = freezed,
    Object? imageUrl = freezed,
    Object? voiceUrl = freezed,
    Object? isDeleted = freezed,
    Object? isEdited = freezed,
    Object? replyToId = freezed,
    Object? forwardedFrom = freezed,
    Object? timestamp = freezed,
    Object? senderUsername = freezed,
  }) {
    return _then(_$MessageDTOImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      conversationId: freezed == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      senderId: freezed == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceUrl: freezed == voiceUrl
          ? _value.voiceUrl
          : voiceUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEdited: freezed == isEdited
          ? _value.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool?,
      replyToId: freezed == replyToId
          ? _value.replyToId
          : replyToId // ignore: cast_nullable_to_non_nullable
              as int?,
      forwardedFrom: freezed == forwardedFrom
          ? _value.forwardedFrom
          : forwardedFrom // ignore: cast_nullable_to_non_nullable
              as int?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      senderUsername: freezed == senderUsername
          ? _value.senderUsername
          : senderUsername // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageDTOImpl implements _MessageDTO {
  const _$MessageDTOImpl(
      {@JsonKey(name: 'id', includeIfNull: false) this.id,
      @JsonKey(name: 'conversation_id', includeIfNull: false)
      this.conversationId,
      @JsonKey(name: 'sender_id', includeIfNull: false) this.senderId,
      @JsonKey(name: 'text', includeIfNull: false) this.text,
      @JsonKey(name: 'image_url', includeIfNull: false) this.imageUrl,
      @JsonKey(name: 'voice_url', includeIfNull: false) this.voiceUrl,
      @JsonKey(name: 'is_deleted', includeIfNull: false) this.isDeleted,
      @JsonKey(name: 'is_edited', includeIfNull: false) this.isEdited,
      @JsonKey(name: 'reply_to_id', includeIfNull: false) this.replyToId,
      @JsonKey(name: 'forwarded_from', includeIfNull: false) this.forwardedFrom,
      @JsonKey(name: 'timestamp', includeIfNull: false) this.timestamp,
      @JsonKey(name: 'sender_username', includeIfNull: false)
      this.senderUsername});

  factory _$MessageDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageDTOImplFromJson(json);

  @override
  @JsonKey(name: 'id', includeIfNull: false)
  final int? id;
  @override
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  final int? conversationId;
  @override
  @JsonKey(name: 'sender_id', includeIfNull: false)
  final int? senderId;
  @override
  @JsonKey(name: 'text', includeIfNull: false)
  final String? text;
  @override
  @JsonKey(name: 'image_url', includeIfNull: false)
  final String? imageUrl;
  @override
  @JsonKey(name: 'voice_url', includeIfNull: false)
  final String? voiceUrl;
  @override
  @JsonKey(name: 'is_deleted', includeIfNull: false)
  final bool? isDeleted;
  @override
  @JsonKey(name: 'is_edited', includeIfNull: false)
  final bool? isEdited;
  @override
  @JsonKey(name: 'reply_to_id', includeIfNull: false)
  final int? replyToId;
  @override
  @JsonKey(name: 'forwarded_from', includeIfNull: false)
  final int? forwardedFrom;
  @override
  @JsonKey(name: 'timestamp', includeIfNull: false)
  final int? timestamp;
  @override
  @JsonKey(name: 'sender_username', includeIfNull: false)
  final String? senderUsername;

  @override
  String toString() {
    return 'MessageDTO(id: $id, conversationId: $conversationId, senderId: $senderId, text: $text, imageUrl: $imageUrl, voiceUrl: $voiceUrl, isDeleted: $isDeleted, isEdited: $isEdited, replyToId: $replyToId, forwardedFrom: $forwardedFrom, timestamp: $timestamp, senderUsername: $senderUsername)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.voiceUrl, voiceUrl) ||
                other.voiceUrl == voiceUrl) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isEdited, isEdited) ||
                other.isEdited == isEdited) &&
            (identical(other.replyToId, replyToId) ||
                other.replyToId == replyToId) &&
            (identical(other.forwardedFrom, forwardedFrom) ||
                other.forwardedFrom == forwardedFrom) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.senderUsername, senderUsername) ||
                other.senderUsername == senderUsername));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      conversationId,
      senderId,
      text,
      imageUrl,
      voiceUrl,
      isDeleted,
      isEdited,
      replyToId,
      forwardedFrom,
      timestamp,
      senderUsername);

  /// Create a copy of MessageDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageDTOImplCopyWith<_$MessageDTOImpl> get copyWith =>
      __$$MessageDTOImplCopyWithImpl<_$MessageDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageDTOImplToJson(
      this,
    );
  }
}

abstract class _MessageDTO implements MessageDTO {
  const factory _MessageDTO(
      {@JsonKey(name: 'id', includeIfNull: false) final int? id,
      @JsonKey(name: 'conversation_id', includeIfNull: false)
      final int? conversationId,
      @JsonKey(name: 'sender_id', includeIfNull: false) final int? senderId,
      @JsonKey(name: 'text', includeIfNull: false) final String? text,
      @JsonKey(name: 'image_url', includeIfNull: false) final String? imageUrl,
      @JsonKey(name: 'voice_url', includeIfNull: false) final String? voiceUrl,
      @JsonKey(name: 'is_deleted', includeIfNull: false) final bool? isDeleted,
      @JsonKey(name: 'is_edited', includeIfNull: false) final bool? isEdited,
      @JsonKey(name: 'reply_to_id', includeIfNull: false) final int? replyToId,
      @JsonKey(name: 'forwarded_from', includeIfNull: false)
      final int? forwardedFrom,
      @JsonKey(name: 'timestamp', includeIfNull: false) final int? timestamp,
      @JsonKey(name: 'sender_username', includeIfNull: false)
      final String? senderUsername}) = _$MessageDTOImpl;

  factory _MessageDTO.fromJson(Map<String, dynamic> json) =
      _$MessageDTOImpl.fromJson;

  @override
  @JsonKey(name: 'id', includeIfNull: false)
  int? get id;
  @override
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  int? get conversationId;
  @override
  @JsonKey(name: 'sender_id', includeIfNull: false)
  int? get senderId;
  @override
  @JsonKey(name: 'text', includeIfNull: false)
  String? get text;
  @override
  @JsonKey(name: 'image_url', includeIfNull: false)
  String? get imageUrl;
  @override
  @JsonKey(name: 'voice_url', includeIfNull: false)
  String? get voiceUrl;
  @override
  @JsonKey(name: 'is_deleted', includeIfNull: false)
  bool? get isDeleted;
  @override
  @JsonKey(name: 'is_edited', includeIfNull: false)
  bool? get isEdited;
  @override
  @JsonKey(name: 'reply_to_id', includeIfNull: false)
  int? get replyToId;
  @override
  @JsonKey(name: 'forwarded_from', includeIfNull: false)
  int? get forwardedFrom;
  @override
  @JsonKey(name: 'timestamp', includeIfNull: false)
  int? get timestamp;
  @override
  @JsonKey(name: 'sender_username', includeIfNull: false)
  String? get senderUsername;

  /// Create a copy of MessageDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageDTOImplCopyWith<_$MessageDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
