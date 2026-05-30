import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/communication/cubit/call_cubit.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<CallCubit, CallState>(
        builder: (context, state) {
          return state.maybeMap(
            inCall: (s) {
              return Stack(
                children: [
                  // Remote Video
                  Positioned.fill(
                    child: s.remoteStream != null
                        ? RTCVideoView(s.remoteRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover)
                        : const Center(child: CircularProgressIndicator(color: AppColors.primary)),
                  ),
                  
                  // Local Video (PiP)
                  if (!s.isVideoMuted)
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 16,
                      right: 16,
                      width: 100,
                      height: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          color: Colors.black54,
                          child: RTCVideoView(s.localRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover, mirror: true),
                        ),
                      ),
                    ),
                    
                  // Controls
                  Positioned(
                    bottom: MediaQuery.of(context).padding.bottom + 24,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ControlButton(
                          icon: s.isAudioMuted ? Icons.mic_off : Icons.mic,
                          color: s.isAudioMuted ? Colors.white54 : Colors.white,
                          backgroundColor: Colors.white24,
                          onTap: () => context.read<CallCubit>().toggleAudio(),
                        ),
                        _ControlButton(
                          icon: s.isVideoMuted ? Icons.videocam_off : Icons.videocam,
                          color: s.isVideoMuted ? Colors.white54 : Colors.white,
                          backgroundColor: Colors.white24,
                          onTap: () => context.read<CallCubit>().toggleVideo(),
                        ),
                        if (!s.isVideoMuted)
                          _ControlButton(
                            icon: Icons.switch_camera,
                            color: Colors.white,
                            backgroundColor: Colors.white24,
                            onTap: () => context.read<CallCubit>().switchCamera(),
                          ),
                        _ControlButton(
                          icon: Icons.call_end,
                          color: Colors.white,
                          backgroundColor: Colors.redAccent,
                          onTap: () => context.read<CallCubit>().hangUp(),
                          size: 64,
                          iconSize: 32,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            outgoingRinging: (s) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primary,
                      child: Icon(Icons.person, size: 50, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    const Text('Звонок...', style: TextStyle(color: Colors.white, fontSize: 20)),
                    const SizedBox(height: 48),
                    FloatingActionButton(
                      heroTag: 'cancel_call',
                      backgroundColor: Colors.redAccent,
                      onPressed: () => context.read<CallCubit>().hangUp(),
                      child: const Icon(Icons.call_end, color: Colors.white),
                    ),
                  ],
                ),
              );
            },
            orElse: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
          );
        },
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.onTap,
    required this.backgroundColor,
    required this.color,
    this.size = 56,
    this.iconSize = 24,
  });
  
  final IconData icon;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color color;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: iconSize),
      ),
    );
  }
}
