import 'package:freezed_annotation/freezed_annotation.dart';

part 'call_signaling_dto.freezed.dart';
part 'call_signaling_dto.g.dart';

@freezed
class CallSignalingDTO with _$CallSignalingDTO {
  const factory CallSignalingDTO({
    required String type,
    @JsonKey(name: 'conversation_id') required int conversationId,
    @JsonKey(name: 'from_user_id') required int fromUserId,
    @JsonKey(name: 'to_user_id') required int toUserId,
    @JsonKey(name: 'has_video', includeIfNull: false) bool? hasVideo,
    @JsonKey(name: 'reason', includeIfNull: false) String? reason,
  }) = _CallSignalingDTO;

  factory CallSignalingDTO.fromJson(Map<String, dynamic> json) =>
      _$CallSignalingDTOFromJson(json);
}
