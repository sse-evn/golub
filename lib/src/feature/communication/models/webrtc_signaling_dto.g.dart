// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webrtc_signaling_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WebRTCSignalingDTOImpl _$$WebRTCSignalingDTOImplFromJson(
        Map<String, dynamic> json) =>
    _$WebRTCSignalingDTOImpl(
      type: json['type'] as String,
      conversationId: (json['conversation_id'] as num).toInt(),
      fromUserId: (json['from_user_id'] as num).toInt(),
      toUserId: (json['to_user_id'] as num).toInt(),
      sdp: json['sdp'] as String?,
      candidate: json['candidate'] as String?,
      sdpMid: json['sdp_mid'] as String?,
      sdpMLineIndex: (json['sdp_mline_index'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WebRTCSignalingDTOImplToJson(
        _$WebRTCSignalingDTOImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'conversation_id': instance.conversationId,
      'from_user_id': instance.fromUserId,
      'to_user_id': instance.toUserId,
      if (instance.sdp case final value?) 'sdp': value,
      if (instance.candidate case final value?) 'candidate': value,
      if (instance.sdpMid case final value?) 'sdp_mid': value,
      if (instance.sdpMLineIndex case final value?) 'sdp_mline_index': value,
    };
