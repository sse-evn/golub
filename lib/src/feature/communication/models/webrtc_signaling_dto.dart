import 'package:freezed_annotation/freezed_annotation.dart';

part 'webrtc_signaling_dto.freezed.dart';
part 'webrtc_signaling_dto.g.dart';

@freezed
class WebRTCSignalingDTO with _$WebRTCSignalingDTO {
  const factory WebRTCSignalingDTO({
    required String type,
    @JsonKey(name: 'conversation_id') required int conversationId,
    @JsonKey(name: 'from_user_id') required int fromUserId,
    @JsonKey(name: 'to_user_id') required int toUserId,
    @JsonKey(name: 'sdp', includeIfNull: false) String? sdp,
    @JsonKey(name: 'candidate', includeIfNull: false) String? candidate,
    @JsonKey(name: 'sdp_mid', includeIfNull: false) String? sdpMid,
    @JsonKey(name: 'sdp_mline_index', includeIfNull: false) int? sdpMLineIndex,
  }) = _WebRTCSignalingDTO;

  factory WebRTCSignalingDTO.fromJson(Map<String, dynamic> json) =>
      _$WebRTCSignalingDTOFromJson(json);
}
