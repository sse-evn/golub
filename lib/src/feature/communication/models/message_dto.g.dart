// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageDTOImpl _$$MessageDTOImplFromJson(Map<String, dynamic> json) =>
    _$MessageDTOImpl(
      id: (json['id'] as num?)?.toInt(),
      conversationId: (json['conversation_id'] as num?)?.toInt(),
      senderId: (json['sender_id'] as num?)?.toInt(),
      text: json['text'] as String?,
      imageUrl: json['image_url'] as String?,
      voiceUrl: json['voice_url'] as String?,
      isDeleted: json['is_deleted'] as bool?,
      isEdited: json['is_edited'] as bool?,
      replyToId: (json['reply_to_id'] as num?)?.toInt(),
      forwardedFrom: (json['forwarded_from'] as num?)?.toInt(),
      timestamp: (json['timestamp'] as num?)?.toInt(),
      senderUsername: json['sender_username'] as String?,
    );

Map<String, dynamic> _$$MessageDTOImplToJson(_$MessageDTOImpl instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.senderId case final value?) 'sender_id': value,
      if (instance.text case final value?) 'text': value,
      if (instance.imageUrl case final value?) 'image_url': value,
      if (instance.voiceUrl case final value?) 'voice_url': value,
      if (instance.isDeleted case final value?) 'is_deleted': value,
      if (instance.isEdited case final value?) 'is_edited': value,
      if (instance.replyToId case final value?) 'reply_to_id': value,
      if (instance.forwardedFrom case final value?) 'forwarded_from': value,
      if (instance.timestamp case final value?) 'timestamp': value,
      if (instance.senderUsername case final value?) 'sender_username': value,
    };
