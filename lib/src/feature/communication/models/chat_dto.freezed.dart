// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChatDTO _$ChatDTOFromJson(Map<String, dynamic> json) {
  return _ChatDTO.fromJson(json);
}

/// @nodoc
mixin _$ChatDTO {
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  int? get conversationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'partner_id', includeIfNull: false)
  int? get partnerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'partner_username', includeIfNull: false)
  String? get partnerUsername => throw _privateConstructorUsedError;
  @JsonKey(name: 'partner_display_name', includeIfNull: false)
  String? get partnerDisplayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
  String? get partnerAvatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'partner_is_verified', includeIfNull: false)
  bool? get partnerIsVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_message_text', includeIfNull: false)
  String? get lastMessageText => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
  int? get lastMessageTimestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'unread_count', includeIfNull: false)
  int? get unreadCount => throw _privateConstructorUsedError;

  /// Serializes this ChatDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatDTOCopyWith<ChatDTO> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatDTOCopyWith<$Res> {
  factory $ChatDTOCopyWith(ChatDTO value, $Res Function(ChatDTO) then) =
      _$ChatDTOCopyWithImpl<$Res, ChatDTO>;
  @useResult
  $Res call(
      {@JsonKey(name: 'conversation_id', includeIfNull: false)
      int? conversationId,
      @JsonKey(name: 'partner_id', includeIfNull: false) int? partnerId,
      @JsonKey(name: 'partner_username', includeIfNull: false)
      String? partnerUsername,
      @JsonKey(name: 'partner_display_name', includeIfNull: false)
      String? partnerDisplayName,
      @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
      String? partnerAvatarUrl,
      @JsonKey(name: 'partner_is_verified', includeIfNull: false)
      bool? partnerIsVerified,
      @JsonKey(name: 'last_message_text', includeIfNull: false)
      String? lastMessageText,
      @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
      int? lastMessageTimestamp,
      @JsonKey(name: 'unread_count', includeIfNull: false) int? unreadCount});
}

/// @nodoc
class _$ChatDTOCopyWithImpl<$Res, $Val extends ChatDTO>
    implements $ChatDTOCopyWith<$Res> {
  _$ChatDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = freezed,
    Object? partnerId = freezed,
    Object? partnerUsername = freezed,
    Object? partnerDisplayName = freezed,
    Object? partnerAvatarUrl = freezed,
    Object? partnerIsVerified = freezed,
    Object? lastMessageText = freezed,
    Object? lastMessageTimestamp = freezed,
    Object? unreadCount = freezed,
  }) {
    return _then(_value.copyWith(
      conversationId: freezed == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      partnerId: freezed == partnerId
          ? _value.partnerId
          : partnerId // ignore: cast_nullable_to_non_nullable
              as int?,
      partnerUsername: freezed == partnerUsername
          ? _value.partnerUsername
          : partnerUsername // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerDisplayName: freezed == partnerDisplayName
          ? _value.partnerDisplayName
          : partnerDisplayName // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerAvatarUrl: freezed == partnerAvatarUrl
          ? _value.partnerAvatarUrl
          : partnerAvatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerIsVerified: freezed == partnerIsVerified
          ? _value.partnerIsVerified
          : partnerIsVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastMessageText: freezed == lastMessageText
          ? _value.lastMessageText
          : lastMessageText // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageTimestamp: freezed == lastMessageTimestamp
          ? _value.lastMessageTimestamp
          : lastMessageTimestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      unreadCount: freezed == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatDTOImplCopyWith<$Res> implements $ChatDTOCopyWith<$Res> {
  factory _$$ChatDTOImplCopyWith(
          _$ChatDTOImpl value, $Res Function(_$ChatDTOImpl) then) =
      __$$ChatDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'conversation_id', includeIfNull: false)
      int? conversationId,
      @JsonKey(name: 'partner_id', includeIfNull: false) int? partnerId,
      @JsonKey(name: 'partner_username', includeIfNull: false)
      String? partnerUsername,
      @JsonKey(name: 'partner_display_name', includeIfNull: false)
      String? partnerDisplayName,
      @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
      String? partnerAvatarUrl,
      @JsonKey(name: 'partner_is_verified', includeIfNull: false)
      bool? partnerIsVerified,
      @JsonKey(name: 'last_message_text', includeIfNull: false)
      String? lastMessageText,
      @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
      int? lastMessageTimestamp,
      @JsonKey(name: 'unread_count', includeIfNull: false) int? unreadCount});
}

/// @nodoc
class __$$ChatDTOImplCopyWithImpl<$Res>
    extends _$ChatDTOCopyWithImpl<$Res, _$ChatDTOImpl>
    implements _$$ChatDTOImplCopyWith<$Res> {
  __$$ChatDTOImplCopyWithImpl(
      _$ChatDTOImpl _value, $Res Function(_$ChatDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = freezed,
    Object? partnerId = freezed,
    Object? partnerUsername = freezed,
    Object? partnerDisplayName = freezed,
    Object? partnerAvatarUrl = freezed,
    Object? partnerIsVerified = freezed,
    Object? lastMessageText = freezed,
    Object? lastMessageTimestamp = freezed,
    Object? unreadCount = freezed,
  }) {
    return _then(_$ChatDTOImpl(
      conversationId: freezed == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      partnerId: freezed == partnerId
          ? _value.partnerId
          : partnerId // ignore: cast_nullable_to_non_nullable
              as int?,
      partnerUsername: freezed == partnerUsername
          ? _value.partnerUsername
          : partnerUsername // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerDisplayName: freezed == partnerDisplayName
          ? _value.partnerDisplayName
          : partnerDisplayName // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerAvatarUrl: freezed == partnerAvatarUrl
          ? _value.partnerAvatarUrl
          : partnerAvatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      partnerIsVerified: freezed == partnerIsVerified
          ? _value.partnerIsVerified
          : partnerIsVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastMessageText: freezed == lastMessageText
          ? _value.lastMessageText
          : lastMessageText // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageTimestamp: freezed == lastMessageTimestamp
          ? _value.lastMessageTimestamp
          : lastMessageTimestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      unreadCount: freezed == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatDTOImpl implements _ChatDTO {
  const _$ChatDTOImpl(
      {@JsonKey(name: 'conversation_id', includeIfNull: false)
      this.conversationId,
      @JsonKey(name: 'partner_id', includeIfNull: false) this.partnerId,
      @JsonKey(name: 'partner_username', includeIfNull: false)
      this.partnerUsername,
      @JsonKey(name: 'partner_display_name', includeIfNull: false)
      this.partnerDisplayName,
      @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
      this.partnerAvatarUrl,
      @JsonKey(name: 'partner_is_verified', includeIfNull: false)
      this.partnerIsVerified,
      @JsonKey(name: 'last_message_text', includeIfNull: false)
      this.lastMessageText,
      @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
      this.lastMessageTimestamp,
      @JsonKey(name: 'unread_count', includeIfNull: false) this.unreadCount});

  factory _$ChatDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatDTOImplFromJson(json);

  @override
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  final int? conversationId;
  @override
  @JsonKey(name: 'partner_id', includeIfNull: false)
  final int? partnerId;
  @override
  @JsonKey(name: 'partner_username', includeIfNull: false)
  final String? partnerUsername;
  @override
  @JsonKey(name: 'partner_display_name', includeIfNull: false)
  final String? partnerDisplayName;
  @override
  @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
  final String? partnerAvatarUrl;
  @override
  @JsonKey(name: 'partner_is_verified', includeIfNull: false)
  final bool? partnerIsVerified;
  @override
  @JsonKey(name: 'last_message_text', includeIfNull: false)
  final String? lastMessageText;
  @override
  @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
  final int? lastMessageTimestamp;
  @override
  @JsonKey(name: 'unread_count', includeIfNull: false)
  final int? unreadCount;

  @override
  String toString() {
    return 'ChatDTO(conversationId: $conversationId, partnerId: $partnerId, partnerUsername: $partnerUsername, partnerDisplayName: $partnerDisplayName, partnerAvatarUrl: $partnerAvatarUrl, partnerIsVerified: $partnerIsVerified, lastMessageText: $lastMessageText, lastMessageTimestamp: $lastMessageTimestamp, unreadCount: $unreadCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatDTOImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerUsername, partnerUsername) ||
                other.partnerUsername == partnerUsername) &&
            (identical(other.partnerDisplayName, partnerDisplayName) ||
                other.partnerDisplayName == partnerDisplayName) &&
            (identical(other.partnerAvatarUrl, partnerAvatarUrl) ||
                other.partnerAvatarUrl == partnerAvatarUrl) &&
            (identical(other.partnerIsVerified, partnerIsVerified) ||
                other.partnerIsVerified == partnerIsVerified) &&
            (identical(other.lastMessageText, lastMessageText) ||
                other.lastMessageText == lastMessageText) &&
            (identical(other.lastMessageTimestamp, lastMessageTimestamp) ||
                other.lastMessageTimestamp == lastMessageTimestamp) &&
            (identical(other.unreadCount, unreadCount) ||
                other.unreadCount == unreadCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      conversationId,
      partnerId,
      partnerUsername,
      partnerDisplayName,
      partnerAvatarUrl,
      partnerIsVerified,
      lastMessageText,
      lastMessageTimestamp,
      unreadCount);

  /// Create a copy of ChatDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatDTOImplCopyWith<_$ChatDTOImpl> get copyWith =>
      __$$ChatDTOImplCopyWithImpl<_$ChatDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatDTOImplToJson(
      this,
    );
  }
}

abstract class _ChatDTO implements ChatDTO {
  const factory _ChatDTO(
      {@JsonKey(name: 'conversation_id', includeIfNull: false)
      final int? conversationId,
      @JsonKey(name: 'partner_id', includeIfNull: false) final int? partnerId,
      @JsonKey(name: 'partner_username', includeIfNull: false)
      final String? partnerUsername,
      @JsonKey(name: 'partner_display_name', includeIfNull: false)
      final String? partnerDisplayName,
      @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
      final String? partnerAvatarUrl,
      @JsonKey(name: 'partner_is_verified', includeIfNull: false)
      final bool? partnerIsVerified,
      @JsonKey(name: 'last_message_text', includeIfNull: false)
      final String? lastMessageText,
      @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
      final int? lastMessageTimestamp,
      @JsonKey(name: 'unread_count', includeIfNull: false)
      final int? unreadCount}) = _$ChatDTOImpl;

  factory _ChatDTO.fromJson(Map<String, dynamic> json) = _$ChatDTOImpl.fromJson;

  @override
  @JsonKey(name: 'conversation_id', includeIfNull: false)
  int? get conversationId;
  @override
  @JsonKey(name: 'partner_id', includeIfNull: false)
  int? get partnerId;
  @override
  @JsonKey(name: 'partner_username', includeIfNull: false)
  String? get partnerUsername;
  @override
  @JsonKey(name: 'partner_display_name', includeIfNull: false)
  String? get partnerDisplayName;
  @override
  @JsonKey(name: 'partner_avatar_url', includeIfNull: false)
  String? get partnerAvatarUrl;
  @override
  @JsonKey(name: 'partner_is_verified', includeIfNull: false)
  bool? get partnerIsVerified;
  @override
  @JsonKey(name: 'last_message_text', includeIfNull: false)
  String? get lastMessageText;
  @override
  @JsonKey(name: 'last_message_timestamp', includeIfNull: false)
  int? get lastMessageTimestamp;
  @override
  @JsonKey(name: 'unread_count', includeIfNull: false)
  int? get unreadCount;

  /// Create a copy of ChatDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatDTOImplCopyWith<_$ChatDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
