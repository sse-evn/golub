// import 'dart:async';
// import 'dart:developer';

// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_callkit_incoming/entities/call_event.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:gap/gap.dart';
// import 'package:golub/src/core/gen/assets.gen.dart';
// import 'package:golub/src/core/theme/resources.dart';
// import 'package:golub/src/core/utils/extensions/context_extension.dart';
// import 'package:golub/src/feature/app/logic/notification_service.dart';
// import 'package:golub/src/feature/app/router/app_router.dart';
// import 'package:golub/src/feature/communication/bloc/video_call_cubit.dart';
// import 'package:golub/src/feature/communication/data/callkit_service.dart';
// import 'package:golub/src/feature/communication/models/video_call_dto.dart';

// class GlobalCallListener extends StatefulWidget {
//   final Widget child;
//   final StackRouter router;
//   const GlobalCallListener({required this.child, required this.router, super.key});
//   @override
//   State<GlobalCallListener> createState() => _GlobalCallListenerState();
// }

// class _GlobalCallListenerState extends State<GlobalCallListener> {
//   StreamSubscription? _subscription;
//   StreamSubscription? _fcmNotificationSubscription;
//   StreamSubscription? _callTapSubscription;
//   bool _chatInitDone = false;
//   Offset _overlayPosition = const Offset(20, 100);

//   @override
//   void initState() {
//     super.initState();
//     widget.router.addListener(_onRouteChanged);
//     _setupCallkitListener();
//   }

//   void _onRouteChanged() {
//     if (mounted) {
//       setState(() {});
//     }
//   }

//   void _setupCallkitListener() {
//     CallkitService.instance.listenEvents((CallEvent event) {
//       log('📞 CallKit event: ${event.event}', name: 'GlobalCallListener');
//       final body = event.body is Map ? Map<String, dynamic>.from(event.body as Map) : <String, dynamic>{};
//       final extra = body['extra'] is Map ? Map<String, dynamic>.from(body['extra'] as Map) : <String, dynamic>{};

//       switch (event.event) {
//         case Event.actionCallAccept:
//           _handleCallAccepted(extra);
//           break;
//         case Event.actionCallDecline:
//           _handleCallDeclined(extra);
//           break;
//         case Event.actionCallEnded:
//           _handleCallEnded(extra);
//           break;
//         case Event.actionCallTimeout:
//           _handleCallTimeout(extra);
//           break;
//         case Event.actionCallCallback:
//           _handleCallAccepted(extra);
//           break;
//         default:
//           break;
//       }
//     });
//   }

//   bool _isNavigatingToCall = false;

//   void _handleCallAccepted(Map<String, dynamic> extra) {
//     if (_isNavigatingToCall) return;

//     final videoCallId = extra['video_call_id'];
//     final chatId = extra['chat_id'];

//     if (widget.router.current.name != VideoCallRoute.name) {
//       _isNavigatingToCall = true;
//       widget.router.push(VideoCallRoute(
//         chatId: chatId is String ? int.tryParse(chatId) : chatId,
//         videoCall: VideoCallDTO(
//           id: videoCallId is String ? int.tryParse(videoCallId) : videoCallId,
//           chatId: chatId is String ? int.tryParse(chatId) : chatId,
//         ),
//         autoAccept: true,
//       )).then((_) {
//         _isNavigatingToCall = false;
//       });
      
//       // Safety reset just in case then() is not called quickly
//       Future.delayed(const Duration(seconds: 1), () {
//         if (mounted) _isNavigatingToCall = false;
//       });
//     }
//   }

//   void _handleCallDeclined(Map<String, dynamic> extra) {
//     // If we are on VideoCallPage, the cubit will handle rejection.
//     // If not on that page, we need to call reject API directly.
//     final cubit = context.read<VideoCallCubit>();
//     if (cubit.state.status == VideoCallStatus.incoming) {
//       cubit.rejectCall();
//     } else {
//       final videoCallId = extra['video_call_id'];
//       if (videoCallId != null) {
//         final id = videoCallId is String ? int.tryParse(videoCallId) : videoCallId;
//         if (id != null) {
//           context.repository.communicationRepository.rejectVideoCall(id);
//         }
//       }
//     }
//   }

//   void _handleCallEnded(Map<String, dynamic> extra) {
//     final cubit = context.read<VideoCallCubit>();
//     final status = cubit.state.status;
//     if (status == VideoCallStatus.active ||
//         status == VideoCallStatus.connecting ||
//         status == VideoCallStatus.calling) {
//       cubit.endCall();
//     }
//   }

//   void _handleCallTimeout(Map<String, dynamic> extra) {
//     final cubit = context.read<VideoCallCubit>();
//     if (cubit.state.status == VideoCallStatus.incoming) {
//       cubit.rejectCall();
//     } else {
//       final videoCallId = extra['video_call_id'];
//       if (videoCallId != null) {
//         final id = videoCallId is String ? int.tryParse(videoCallId) : videoCallId;
//         if (id != null) {
//           context.repository.communicationRepository.rejectVideoCall(id);
//         }
//       }
//     }
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _subscription?.cancel();

//     final authRepository = context.repository.authRepository;
//     final communicationRepository = context.repository.communicationRepository;

//     if (authRepository.isAuthenticated) {
//       // Ensure base WebSocket connection is established
//       communicationRepository.connectWebSocket();
//       final user = authRepository.user;
//       if (user != null && !_chatInitDone) {
//         _chatInitDone = true;
//         communicationRepository.getChats().then((chats) {
//           for (final chat in chats) {
//             if (chat.id != null) {
//               communicationRepository.subscribeToChat(chat.id!);
//             }
//           }
//         }).catchError((e) {
//           _chatInitDone = false;
//         });
//       }
//     } else {
//       // Ensure WebSocket is disconnected if not authenticated
//       communicationRepository.disconnectWebSocket();
//       _chatInitDone = false;
//     }

//     _subscription = communicationRepository.callEvents.listen((event) {
//       final wsEvent = event['event'] as String;

//       if (wsEvent == 'video-call.started') {
//         final currentUserId = context.repository.authRepository.user?.user?.id;

//         // Extract video_call object safely
//         final rawVideoCall = event.containsKey('video_call')
//             ? event['video_call'] as Map<String, dynamic>
//             : event;
//         final initiatorId = rawVideoCall['initiator_id'] as int?;

//         if (initiatorId != null && initiatorId != currentUserId) {
//           // Show native CallKit incoming call screen
//           final videoCall = VideoCallDTO.fromJson(rawVideoCall);
//           final callerName = videoCall.initiator?.doctor?.name ??
//               videoCall.initiator?.name ??
//               'Входящий звонок';
//           final avatar = videoCall.initiator?.doctor?.photoUrl ??
//               videoCall.initiator?.photoUrl;

//           CallkitService.instance.showIncomingCall(
//             callerName: callerName,
//             avatar: avatar,
//             extra: <String, dynamic>{
//               'video_call_id': videoCall.id?.toString(),
//               'chat_id': videoCall.chatId?.toString(),
//               'type': 'video_call_started',
//             },
//           );
//         }
//       } else if (wsEvent == 'video-call.ended' || wsEvent == 'video-call.rejected') {
//         // Close the native call screen if it's showing
//         CallkitService.instance.endAllCalls();
//       }
//     });

//     _fcmNotificationSubscription?.cancel();
//     _fcmNotificationSubscription =
//         NotificationService.instance.notificationTapStream.listen((data) {
//       log('📩 Tapped FCM Notification: $data', name: 'GlobalCallListener');
//       _navigateFromFCMNotificationData(data);
//     });

//     if (NotificationService.instance.initialNotificationData != null) {
//       final data = NotificationService.instance.initialNotificationData!;
//       NotificationService.instance.initialNotificationData = null;
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _navigateFromFCMNotificationData(data);
//       });
//     }

//     _callTapSubscription?.cancel();
//     _callTapSubscription =
//         NotificationService.instance.callTapStream.listen((data) {
//       log('📩 Tapped Call Notification: $data', name: 'GlobalCallListener');
//       _handleCallAccepted(data);
//     });

//     if (NotificationService.instance.initialCallTapData != null) {
//       final data = NotificationService.instance.initialCallTapData!;
//       NotificationService.instance.initialCallTapData = null;
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _handleCallAccepted(data);
//       });
//     }

//     // Handle initial call data from killed state (CallKit accepted before Flutter started)
//     _checkInitialCallkitAction();
//   }

//   Future<void> _checkInitialCallkitAction() async {
//     final activeCalls = await CallkitService.instance.getActiveCalls();
//     if (activeCalls.isNotEmpty) {
//       final call = activeCalls.first;
//       if (call is Map) {
//         final body = Map<String, dynamic>.from(call);
//         final extra = body['extra'] is Map ? Map<String, dynamic>.from(body['extra'] as Map) : <String, dynamic>{};
//         if (extra.containsKey('video_call_id')) {
//           _handleCallAccepted(extra);
//         }
//       }
//     }
//   }

//   int? _lastHandledNotificationMessageId;

//   void _navigateFromFCMNotificationData(Map<String, dynamic> data) {
//     final messageId = data['message_id'];
//     if (messageId != null) {
//       final mId = messageId is String ? int.tryParse(messageId) : messageId;
//       if (mId != null && _lastHandledNotificationMessageId == mId) {
//         return;
//       }
//       _lastHandledNotificationMessageId = mId as int?;
//     }

//     final chatId = data['chat_id'];
//     if (chatId != null) {
//       final id = chatId is String ? int.tryParse(chatId) : chatId;
//       if (id != null) {
//         widget.router.push(ChatRoute(chatId: id));
//       }
//     }
//   }

//   @override
//   void dispose() {
//     widget.router.removeListener(_onRouteChanged);
//     _subscription?.cancel();
//     _fcmNotificationSubscription?.cancel();
//     _callTapSubscription?.cancel();
//     CallkitService.instance.cancelEventListener();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<VideoCallCubit, VideoCallState>(
//       builder: (context, state) {
//         final isCallActive = state.status == VideoCallStatus.active ||
//             state.status == VideoCallStatus.connecting ||
//             state.status == VideoCallStatus.calling ||
//             state.status == VideoCallStatus.incoming;

//         final isCallPage = widget.router.current.name == VideoCallRoute.name;

//         return Stack(
//           children: [
//             widget.child,
//             if (isCallActive && !isCallPage)
//               Positioned(
//                 left: _overlayPosition.dx,
//                 top: _overlayPosition.dy,
//                 child: GestureDetector(
//                   onPanUpdate: (details) {
//                     setState(() {
//                       _overlayPosition += details.delta;
//                     });
//                   },
//                   child: _buildOverlayChild(),
//                 ),
//               ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _buildOverlayChild() {
//     return GestureDetector(
//       onTap: () {
//         widget.router.push(VideoCallRoute());
//       },
//       child: Material(
//         elevation: 8,
//         borderRadius: BorderRadius.circular(16),
//         color: AppColors.primary,
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               SvgPicture.asset(
//                 Assets.icons.video.path,
//                 color: Colors.white,
//               ),
//               const Gap(8),
//               Text(
//                 context.localized.active_call,
//                 style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
