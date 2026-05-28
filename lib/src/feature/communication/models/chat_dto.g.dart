// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatDTOImpl _$$ChatDTOImplFromJson(Map<String, dynamic> json) =>
    _$ChatDTOImpl(
      conversationId: (json['conversation_id'] as num?)?.toInt(),
      partnerId: (json['partner_id'] as num?)?.toInt(),
      partnerUsername: json['partner_username'] as String?,
      partnerDisplayName: json['partner_display_name'] as String?,
      partnerAvatarUrl: json['partner_avatar_url'] as String?,
      partnerIsVerified: json['partner_is_verified'] as bool?,
      lastMessageText: json['last_message_text'] as String?,
      lastMessageTimestamp: (json['last_message_timestamp'] as num?)?.toInt(),
      unreadCount: (json['unread_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ChatDTOImplToJson(_$ChatDTOImpl instance) =>
    <String, dynamic>{
      if (instance.conversationId case final value?) 'conversation_id': value,
      if (instance.partnerId case final value?) 'partner_id': value,
      if (instance.partnerUsername case final value?) 'partner_username': value,
      if (instance.partnerDisplayName case final value?)
        'partner_display_name': value,
      if (instance.partnerAvatarUrl case final value?)
        'partner_avatar_url': value,
      if (instance.partnerIsVerified case final value?)
        'partner_is_verified': value,
      if (instance.lastMessageText case final value?)
        'last_message_text': value,
      if (instance.lastMessageTimestamp case final value?)
        'last_message_timestamp': value,
      if (instance.unreadCount case final value?) 'unread_count': value,
    };
