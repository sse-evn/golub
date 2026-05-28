import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_dto.freezed.dart';
part 'chat_dto.g.dart';

@freezed
class ChatDTO with _$ChatDTO {
  const factory ChatDTO({
    @JsonKey(name: 'conversation_id', includeIfNull: false) int? conversationId,
    @JsonKey(name: 'partner_id', includeIfNull: false) int? partnerId,
    @JsonKey(name: 'partner_username', includeIfNull: false) String? partnerUsername,
    @JsonKey(name: 'partner_display_name', includeIfNull: false) String? partnerDisplayName,
    @JsonKey(name: 'partner_avatar_url', includeIfNull: false) String? partnerAvatarUrl,
    @JsonKey(name: 'partner_is_verified', includeIfNull: false) bool? partnerIsVerified,
    @JsonKey(name: 'last_message_text', includeIfNull: false) String? lastMessageText,
    @JsonKey(name: 'last_message_timestamp', includeIfNull: false) int? lastMessageTimestamp,
    @JsonKey(name: 'unread_count', includeIfNull: false) int? unreadCount,
  }) = _ChatDTO;

  factory ChatDTO.fromJson(Map<String, dynamic> json) =>
      _$ChatDTOFromJson(json);
}
