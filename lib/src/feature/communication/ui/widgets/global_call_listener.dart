import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/communication/cubit/call_cubit.dart';
import 'package:golub/src/feature/communication/ui/pages/call_page.dart';

class GlobalCallListener extends StatelessWidget {
  const GlobalCallListener({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CallCubit, CallState>(
      builder: (context, state) {
        return Stack(
          textDirection: TextDirection.ltr,
          children: [
            child,
            
            // Incoming Call Overlay
            if (state.maybeMap(
              incomingRinging: (_) => true,
              orElse: () => false,
            ))
              Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.5),
                  child: state.maybeMap(
                    incomingRinging: (s) => IncomingCallOverlay(callerId: s.callerId, hasVideo: s.hasVideo),
                    orElse: () => const SizedBox.shrink(),
                  ),
                ),
              ),

            // Active Call or Outgoing Ringing Overlay
            if (state.maybeMap(
              inCall: (_) => true,
              outgoingRinging: (_) => true,
              orElse: () => false,
            ))
              const Positioned.fill(
                child: CallPage(),
              ),
          ],
        );
      },
    );
  }
}

class IncomingCallOverlay extends StatelessWidget {
  const IncomingCallOverlay({super.key, required this.callerId, required this.hasVideo});
  final int callerId;
  final bool hasVideo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 46, 46, 52),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 20,
                spreadRadius: 5,
              )
            ]
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                'Входящий звонок',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'User $callerId',
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    heroTag: 'decline',
                    backgroundColor: Colors.redAccent,
                    onPressed: () {
                      context.read<CallCubit>().declineCall();
                    },
                    child: const Icon(Icons.call_end),
                  ),
                  FloatingActionButton(
                    heroTag: 'accept',
                    backgroundColor: Colors.green,
                    onPressed: () {
                      context.read<CallCubit>().acceptCall();
                    },
                    child: Icon(hasVideo ? Icons.videocam : Icons.call),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
