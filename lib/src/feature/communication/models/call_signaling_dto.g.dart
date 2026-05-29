// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_signaling_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CallSignalingDTOImpl _$$CallSignalingDTOImplFromJson(
        Map<String, dynamic> json) =>
    _$CallSignalingDTOImpl(
      type: json['type'] as String,
      conversationId: (json['conversation_id'] as num).toInt(),
      fromUserId: (json['from_user_id'] as num).toInt(),
      toUserId: (json['to_user_id'] as num).toInt(),
      hasVideo: json['has_video'] as bool?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$CallSignalingDTOImplToJson(
        _$CallSignalingDTOImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'conversation_id': instance.conversationId,
      'from_user_id': instance.fromUserId,
      'to_user_id': instance.toUserId,
      if (instance.hasVideo case final value?) 'has_video': value,
      if (instance.reason case final value?) 'reason': value,
    };
