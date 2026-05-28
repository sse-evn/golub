import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_dto.freezed.dart';
part 'message_dto.g.dart';

@freezed
class MessageDTO with _$MessageDTO {
  const factory MessageDTO({
    @JsonKey(name: 'id', includeIfNull: false) int? id,
    @JsonKey(name: 'conversation_id', includeIfNull: false) int? conversationId,
    @JsonKey(name: 'sender_id', includeIfNull: false) int? senderId,
    @JsonKey(name: 'text', includeIfNull: false) String? text,
    @JsonKey(name: 'image_url', includeIfNull: false) String? imageUrl,
    @JsonKey(name: 'voice_url', includeIfNull: false) String? voiceUrl,
    @JsonKey(name: 'is_deleted', includeIfNull: false) bool? isDeleted,
    @JsonKey(name: 'is_edited', includeIfNull: false) bool? isEdited,
    @JsonKey(name: 'reply_to_id', includeIfNull: false) int? replyToId,
    @JsonKey(name: 'forwarded_from', includeIfNull: false) int? forwardedFrom,
    @JsonKey(name: 'timestamp', includeIfNull: false) int? timestamp,
    @JsonKey(name: 'sender_username', includeIfNull: false) String? senderUsername,
  }) = _MessageDTO;

  factory MessageDTO.fromJson(Map<String, dynamic> json) =>
      _$MessageDTOFromJson(json);
}
