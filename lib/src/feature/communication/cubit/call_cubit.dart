import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:golub/src/feature/auth/data/auth_repository.dart';
import 'package:golub/src/feature/communication/data/call_repository.dart';
import 'package:golub/src/feature/communication/models/call_signaling_dto.dart';
import 'package:golub/src/feature/communication/models/webrtc_signaling_dto.dart';
import 'package:permission_handler/permission_handler.dart';

part 'call_cubit.freezed.dart';

@freezed
class CallState with _$CallState {
  const factory CallState.idle() = _Idle;
  const factory CallState.incomingRinging({
    required int conversationId,
    required int callerId,
    required bool hasVideo,
  }) = _IncomingRinging;
  const factory CallState.outgoingRinging({
    required int conversationId,
    required int calleeId,
    required bool hasVideo,
  }) = _OutgoingRinging;
  const factory CallState.inCall({
    required int conversationId,
    required int partnerId,
    required MediaStream localStream,
    MediaStream? remoteStream,
    @Default(false) bool isAudioMuted,
    @Default(false) bool isVideoMuted,
    required RTCVideoRenderer localRenderer,
    required RTCVideoRenderer remoteRenderer,
  }) = _InCall;
}

class CallCubit extends Cubit<CallState> {
  CallCubit({
    required ICallRepository callRepository,
    required IAuthRepository authRepository,
  })  : _callRepository = callRepository,
        _authRepository = authRepository,
        super(const CallState.idle());

  final ICallRepository _callRepository;
  final IAuthRepository _authRepository;

  StreamSubscription? _callSub;
  StreamSubscription? _webrtcSub;

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;

  RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();

  List<RTCIceCandidate> _remoteCandidates = [];
  bool _isRemoteDescriptionSet = false;

  bool _isFrontCamera = true;
  bool _isUpdatingMedia = false;

  int? get _currentUserId {
    return _authRepository.user?.user?.id;
  }

  String? get _token {
    return _authRepository.user?.token;
  }

  Future<void> init() async {
    final token = _token;
    if (token == null) return;

    await _localRenderer.initialize();
    await _remoteRenderer.initialize();

    _callRepository.callWSService.connect(token: token);
    _callRepository.webrtcWSService.connect(token: token);

    _callSub =
        _callRepository.callWSService.callStream.listen(_handleCallSignal);
    _webrtcSub = _callRepository.webrtcWSService.webrtcStream
        .listen(_handleWebRTCSignal);
  }

  void _handleCallSignal(CallSignalingDTO signal) {
    if (signal.type == 'call_request') {
      if (state is! _Idle) {
        // Busy
        _callRepository.callWSService.sendSignal(CallSignalingDTO(
          type: 'call_reject',
          conversationId: signal.conversationId,
          fromUserId: _currentUserId!,
          toUserId: signal.fromUserId,
          reason: 'busy',
        ));
        return;
      }

      emit(CallState.incomingRinging(
        conversationId: signal.conversationId,
        callerId: signal.fromUserId,
        hasVideo: signal.hasVideo ?? false,
      ));
    } else if (signal.type == 'call_ready') {
      state.maybeWhen(
        outgoingRinging: (convId, calleeId, hasVideo) async {
          await _startWebRTC(convId, calleeId, hasVideo, isCaller: true);
        },
        orElse: () {},
      );
    } else if (signal.type == 'call_reject') {
      _endCall();
    } else if (signal.type == 'hangup') {
      _endCall();
    }
  }

  void _handleWebRTCSignal(WebRTCSignalingDTO signal) async {
    if (_peerConnection == null) return;

    try {
      if (signal.type == 'offer') {
        await _peerConnection!.setRemoteDescription(
          RTCSessionDescription(signal.sdp!, 'offer'),
        );
        _isRemoteDescriptionSet = true;
        _addQueuedCandidates();
        final answer = await _peerConnection!.createAnswer();
        await _peerConnection!.setLocalDescription(answer);
        _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
          type: 'answer',
          conversationId: signal.conversationId,
          fromUserId: _currentUserId!,
          toUserId: signal.fromUserId,
          sdp: answer.sdp,
        ));
      } else if (signal.type == 'answer') {
        await _peerConnection!.setRemoteDescription(
          RTCSessionDescription(signal.sdp!, 'answer'),
        );
        _isRemoteDescriptionSet = true;
        _addQueuedCandidates();
      } else if (signal.type == 'ice') {
        final candidate = RTCIceCandidate(
          signal.candidate!,
          signal.sdpMid!,
          signal.sdpMLineIndex!,
        );
        if (_isRemoteDescriptionSet) {
          await _peerConnection!.addCandidate(candidate);
        } else {
          _remoteCandidates.add(candidate);
        }
      } else if (signal.type == 'hangup') {
        _endCall();
      }
    } catch (e) {
      // Print removed
    }
  }

  Future<void> _addQueuedCandidates() async {
    for (var candidate in _remoteCandidates) {
      await _peerConnection?.addCandidate(candidate);
    }
    _remoteCandidates.clear();
  }

  Future<void> startCall(int conversationId, int calleeId,
      {bool hasVideo = true}) async {
    final userId = _currentUserId;
    if (userId == null) return;

    try {
      final status = await [Permission.camera, Permission.microphone].request();
      if (status[Permission.camera]!.isDenied ||
          status[Permission.microphone]!.isDenied) return;
    } catch (e) {
      // Ignore exception (like MissingPluginException) on platforms where permission_handler is not supported (e.g., Linux desktop).
      // getUserMedia will handle permissions on its own if necessary.
    }

    emit(CallState.outgoingRinging(
      conversationId: conversationId,
      calleeId: calleeId,
      hasVideo: hasVideo,
    ));

    _callRepository.callWSService.sendSignal(CallSignalingDTO(
      type: 'call_request',
      conversationId: conversationId,
      fromUserId: userId,
      toUserId: calleeId,
      hasVideo: hasVideo,
    ));
  }

  Future<void> acceptCall() async {
    await state.maybeWhen(
      incomingRinging: (convId, callerId, hasVideo) async {
        final userId = _currentUserId;
        if (userId == null) return;

        try {
          final status =
              await [Permission.camera, Permission.microphone].request();
          if (status[Permission.camera]!.isDenied ||
              status[Permission.microphone]!.isDenied) return;
        } catch (e) {
          // Ignore unsupported platform exceptions
        }

        await _startWebRTC(convId, callerId, hasVideo, isCaller: false);

        _callRepository.callWSService.sendSignal(CallSignalingDTO(
          type: 'call_ready',
          conversationId: convId,
          fromUserId: userId,
          toUserId: callerId,
        ));
      },
      orElse: () {},
    );
  }

  void declineCall() {
    state.maybeWhen(
      incomingRinging: (convId, callerId, _) {
        final userId = _currentUserId;
        if (userId != null) {
          _callRepository.callWSService.sendSignal(CallSignalingDTO(
            type: 'call_reject',
            conversationId: convId,
            fromUserId: userId,
            toUserId: callerId,
            reason: 'declined',
          ));
        }
        _endCall();
      },
      orElse: () => _endCall(),
    );
  }

  void hangUp() {
    state.maybeMap(
      outgoingRinging: (s) {
        _callRepository.callWSService.sendSignal(CallSignalingDTO(
          type: 'hangup',
          conversationId: s.conversationId,
          fromUserId: _currentUserId!,
          toUserId: s.calleeId,
        ));
      },
      inCall: (s) {
        _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
          type: 'hangup',
          conversationId: s.conversationId,
          fromUserId: _currentUserId!,
          toUserId: s.partnerId,
        ));
      },
      orElse: () {},
    );
    _endCall();
  }

  Future<void> _startWebRTC(int conversationId, int partnerId, bool hasVideo,
      {required bool isCaller}) async {
    try {
      _isRemoteDescriptionSet = false;
      _remoteCandidates.clear();

      final configuration = <String, dynamic>{
        "iceServers": [
          {
            "urls": ["stun:89.207.253.32:3478"],
          },
          {
            "urls": ["turn:89.207.253.32:3478"],
            "username": "evn",
            "credential": "Erbaqytm123",
          },
        ],
      };

      final constraints = <String, dynamic>{
        'mandatory': {},
        'optional': [
          {'DtlsSrtpKeyAgreement': true},
        ],
      };

      _peerConnection = await createPeerConnection(configuration, constraints);

      _peerConnection!.onIceCandidate = (candidate) {
        _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
          type: 'ice',
          conversationId: conversationId,
          fromUserId: _currentUserId!,
          toUserId: partnerId,
          candidate: candidate.candidate,
          sdpMid: candidate.sdpMid,
          sdpMLineIndex: candidate.sdpMLineIndex,
        ));
      };

      _peerConnection!.onConnectionState = (state) {
        if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
            state == RTCPeerConnectionState.RTCPeerConnectionStateClosed) {
          _endCall();
        }
      };

      _peerConnection!.onTrack = (event) {
        if (event.streams.isNotEmpty) {
          _remoteStream = event.streams[0];
          _remoteRenderer.srcObject = _remoteStream;

          try {
            Helper.setSpeakerphoneOn(true);
          } catch (_) {}

          state.maybeMap(
            inCall: (s) {
              emit(s.copyWith(remoteStream: _remoteStream));
            },
            orElse: () {},
          );
        }
      };

      _peerConnection!.onAddStream = (stream) {
        if (_remoteStream == null) {
          _remoteStream = stream;
          _remoteRenderer.srcObject = _remoteStream;
          
          try {
            // Включаем громкую связь при получении видео/аудио
            Helper.setSpeakerphoneOn(true);
          } catch (_) {}

          state.maybeMap(
            inCall: (s) {
              emit(s.copyWith(remoteStream: _remoteStream));
            },
            orElse: () {},
          );
        }
      };

      _localStream = await navigator.mediaDevices.getUserMedia({
        'audio': {
          'echoCancellation': true,
          'noiseSuppression': true,
          'autoGainControl': true,
        },
        'video': hasVideo ? {
          'facingMode': _isFrontCamera ? 'user' : 'environment',
          'height': 480,
          'width': 640,
        } : false,
      });

      _localRenderer.srcObject = _localStream;
      try {
        if (hasVideo) {
          Helper.setSpeakerphoneOn(true).catchError((_) {});
        } else {
          Helper.setSpeakerphoneOn(true).catchError(
              (_) {}); // Always on for testing, or standard call routing.
        }
      } catch (_) {
        // Ignore on unsupported platforms
      }
      for (final track in _localStream!.getTracks()) {
        await _peerConnection!.addTrack(track, _localStream!);
      }

      emit(CallState.inCall(
        conversationId: conversationId,
        partnerId: partnerId,
        localStream: _localStream!,
        localRenderer: _localRenderer,
        remoteRenderer: _remoteRenderer,
        remoteStream: _remoteStream,
      ));

      if (isCaller) {
        final offer = await _peerConnection!.createOffer();
        await _peerConnection!.setLocalDescription(offer);
        _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
          type: 'offer',
          conversationId: conversationId,
          fromUserId: _currentUserId!,
          toUserId: partnerId,
          sdp: offer.sdp,
        ));
      }
    } catch (e) {
      _endCall();
    }
  }

  void toggleAudio() {
    state.maybeMap(
      inCall: (s) {
        if (_localStream != null) {
          final audioTracks = _localStream!.getAudioTracks();
          if (audioTracks.isNotEmpty) {
            audioTracks[0].enabled = !audioTracks[0].enabled;
            emit(s.copyWith(isAudioMuted: !audioTracks[0].enabled));
          }
        }
      },
      orElse: () {},
    );
  }

  Future<void> toggleVideo() async {
    await state.maybeMap(
      inCall: (s) async {
        if (_isUpdatingMedia || _peerConnection == null || _localStream == null) return;
        _isUpdatingMedia = true;

        try {
          final currentStream = _localStream!;

          final senders = await _peerConnection!.getSenders();
          RTCRtpSender? videoSender;
          for (final sender in senders) {
            if (sender.track?.kind == 'video') {
              videoSender = sender;
              break;
            }
          }

          if (videoSender != null) {
            await _peerConnection!.removeTrack(videoSender);
            videoSender.track?.stop();
            currentStream.removeTrack(videoSender.track!);
          }

          final wasMuted = s.isVideoMuted;
          final newMuted = !wasMuted;

          if (!newMuted) {
            final newStream = await navigator.mediaDevices.getUserMedia({
              'video': {
                'facingMode': _isFrontCamera ? 'user' : 'environment',
                'height': 480,
                'width': 640,
              },
            });
            final newTrack = newStream.getVideoTracks().first;
            await _peerConnection!.addTrack(newTrack, currentStream);
            currentStream.addTrack(newTrack);
          }

          _localRenderer.srcObject = currentStream;
          emit(s.copyWith(isVideoMuted: newMuted));

          final offer = await _peerConnection!.createOffer();
          await _peerConnection!.setLocalDescription(offer);
          _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
            type: 'offer',
            conversationId: s.conversationId,
            fromUserId: _currentUserId!,
            toUserId: s.partnerId,
            sdp: offer.sdp,
          ));
        } catch (_) {}

        _isUpdatingMedia = false;
      },
      orElse: () {},
    );
  }

  Future<void> switchCamera() async {
    await state.maybeMap(
      inCall: (s) async {
        if (s.isVideoMuted || _isUpdatingMedia || _peerConnection == null || _localStream == null) return;
        _isUpdatingMedia = true;

        try {
          final currentStream = _localStream!;

          final senders = await _peerConnection!.getSenders();
          RTCRtpSender? videoSender;
          for (final sender in senders) {
            if (sender.track?.kind == 'video') {
              videoSender = sender;
              break;
            }
          }

          if (videoSender != null) {
            await _peerConnection!.removeTrack(videoSender);
            videoSender.track?.stop();
            currentStream.removeTrack(videoSender.track!);
          }

          _isFrontCamera = !_isFrontCamera;
          final newStream = await navigator.mediaDevices.getUserMedia({
            'video': {
              'facingMode': _isFrontCamera ? 'user' : 'environment',
              'height': 480,
              'width': 640,
            },
          });
          final newTrack = newStream.getVideoTracks().first;
          await _peerConnection!.addTrack(newTrack, currentStream);
          currentStream.addTrack(newTrack);

          _localRenderer.srcObject = currentStream;

          final offer = await _peerConnection!.createOffer();
          await _peerConnection!.setLocalDescription(offer);
          _callRepository.webrtcWSService.sendSignal(WebRTCSignalingDTO(
            type: 'offer',
            conversationId: s.conversationId,
            fromUserId: _currentUserId!,
            toUserId: s.partnerId,
            sdp: offer.sdp,
          ));
        } catch (_) {}

        _isUpdatingMedia = false;
      },
      orElse: () {},
    );
  }

  void _endCall() {
    try {
      _localStream?.getTracks().forEach((track) => track.stop());
      _localStream?.dispose().catchError((_) {});
    } catch (_) {}
    _localStream = null;

    try {
      _remoteStream?.dispose().catchError((_) {});
    } catch (_) {}
    _remoteStream = null;

    try {
      _peerConnection?.close().catchError((_) {});
    } catch (_) {}
    _peerConnection = null;

    try {
      _localRenderer.srcObject = null;
      _remoteRenderer.srcObject = null;
    } catch (_) {}

    emit(const CallState.idle());
  }

  @override
  Future<void> close() {
    _callSub?.cancel();
    _webrtcSub?.cancel();
    _endCall();
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    return super.close();
  }
}
