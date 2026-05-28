// import 'dart:async';
// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io';
// // import 'package:golub/src/feature/app/router/app_router.dart';
// import 'package:golub/src/feature/auth/database/auth_dao.dart';
// // import 'package:auto_route/auto_route.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:golub/src/feature/communication/data/callkit_service.dart';

// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   if (message.data['type'] == 'video_call_started') {
//     final callerName = message.data['caller_name'] ?? 'Входящий звонок';
//     final avatar = message.data['caller_avatar'];
    
//     await CallkitService.instance.showIncomingCall(
//       callerName: callerName,
//       avatar: avatar,
//       extra: message.data,
//     );
//   }
// }

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// const _tag = 'NotificationService';

// const AndroidNotificationChannel channel = AndroidNotificationChannel(
//   'chat_messages', // id
//   'Сообщения чата', // title
//   description: 'Уведомления о новых сообщениях в чате', // description
//   importance: Importance.high,
//   playSound: true,
//   enableVibration: true,
// );

// class NotificationService {
//   NotificationService._internal();
//   static final NotificationService instance = NotificationService._internal();
//   factory NotificationService() => instance;

//   late FirebaseMessaging _messaging;

//   final _callTapController = StreamController<Map<String, dynamic>>.broadcast();
//   Stream<Map<String, dynamic>> get callTapStream => _callTapController.stream;

//   final _notificationStreamController = StreamController<Map<String, dynamic>>.broadcast();
//   Stream<Map<String, dynamic>> get notificationStream => _notificationStreamController.stream;

//   final _notificationTapStreamController = StreamController<Map<String, dynamic>>.broadcast();
//   Stream<Map<String, dynamic>> get notificationTapStream => _notificationTapStreamController.stream;

//   Map<String, dynamic>? initialCallTapData;
//   Map<String, dynamic>? initialNotificationData;

//   Future<void> saveDeviceToken({
//     required IAuthDao authDao,
//   }) async {
//     try {
//       final deviceToken = await getDeviceToken(authDao: authDao);
//       if (deviceToken != null) {
//         await authDao.deviceToken.setValue(deviceToken);
//       }
//       log('$deviceToken', name: _tag);
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<void> init() async {
//     _messaging = FirebaseMessaging.instance;

//     final settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     log('Permission status: ${settings.authorizationStatus}', name: _tag);

//     await _messaging.setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     if (Platform.isAndroid) {
//       await flutterLocalNotificationsPlugin
//           .resolvePlatformSpecificImplementation<
//               AndroidFlutterLocalNotificationsPlugin>()
//           ?.createNotificationChannel(channel);
//       log(' Notification channel created', name: _tag);
//     }

//     const initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     final darwinNotificationCategories = <DarwinNotificationCategory>[];

//     final initializationSettingsIOs = DarwinInitializationSettings(
//       notificationCategories: darwinNotificationCategories,
//     );

//     final initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOs,
//     );

//     final notificationAppLaunchDetails =
//         await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();
//     if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
//       final payload =
//           notificationAppLaunchDetails?.notificationResponse?.payload;
//       if (payload != null) {
//         try {
//           final data = jsonDecode(payload);
//           if (data['type'] == 'video_call_started') {
//             initialCallTapData = data;
//           } else if (data['type'] == 'chat_message' || data['type'] == 'appointment_status_changed') {
//             initialNotificationData = data;
//           }
//         } catch (e) {
//           log('Error parsing initial notification payload: $e', name: _tag);
//         }
//       }
//     }

//     await flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         log('Notification tapped: ${response.payload}', name: _tag);
//         if (response.payload != null) {
//           try {
//             final data = jsonDecode(response.payload!);
//             if (data['type'] == 'video_call_started') {
//               _callTapController.add(data);
//             } else if (data['type'] == 'chat_message' || data['type'] == 'appointment_status_changed') {
//               _notificationTapStreamController.add(data);
//               _notificationStreamController.add(data);
//             }
//           } catch (e) {
//             log('Error parsing notification payload: $e', name: _tag);
//           }
//         }
//       },
//     );

//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       log('📩 Message received while app is in FOREGROUND', name: _tag);
//       log('Title: ${message.notification?.title}', name: _tag);
//       log('Body: ${message.notification?.body}', name: _tag);
//       log('id: ${message.threadId}', name: _tag);
//       log('data: ${message.data}', name: _tag);

//       if (message.data['type'] == 'video_call_started') {
//         _showIncomingCallViaCallkit(message.data);
//         return;
//       } else if (message.data['type'] == 'chat_message' || message.data['type'] == 'appointment_status_changed') {
//         _notificationStreamController.add(message.data);
//       }

//       final notification = message.notification;

//       // On iOS, foreground notifications are handled by the system
//       // because we set setForegroundNotificationPresentationOptions above.
//       if (Platform.isIOS) {
//         return;
//       }

//       if (notification != null) {
//         flutterLocalNotificationsPlugin.show(
//           notification.hashCode,
//           notification.title,
//           notification.body,
//           NotificationDetails(
//             android: AndroidNotificationDetails(
//               channel.id,
//               channel.name,
//               channelDescription: channel.description,
//               importance: Importance.high,
//               priority: Priority.high,
//               icon: '@mipmap/ic_launcher',
//               playSound: true,
//               enableVibration: true,
//             ),
//           ),
//           payload: jsonEncode(message.data),
//         );

//         log(' Notification displayed', name: _tag);
//       }
//     });

//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

//     await onMessageOpenedApp();
//     log(' NotificationService initialized', name: _tag);
//   }

//   Future<void> _showIncomingCallViaCallkit(Map<String, dynamic> data) async {
//     final callerName = data['caller_name'] ?? 'Входящий звонок';
//     final avatar = data['caller_avatar'];

//     await CallkitService.instance.showIncomingCall(
//       callerName: callerName,
//       avatar: avatar,
//       extra: data,
//     );
//   }

//   Future<void> onMessageOpenedApp() async {
//     final message = await FirebaseMessaging.instance.getInitialMessage();
//     if (message != null) {
//       if (message.data['type'] == 'video_call_started') {
//         initialCallTapData = message.data;
//       } else if (message.data['type'] == 'chat_message' || message.data['type'] == 'appointment_status_changed') {
//         initialNotificationData = message.data;
//       }
//     }

//     FirebaseMessaging.onMessageOpenedApp.listen((event) async {
//       if (event.data['type'] == 'video_call_started') {
//         _callTapController.add(event.data);
//       } else if (event.data['type'] == 'chat_message' || event.data['type'] == 'appointment_status_changed') {
//         _notificationTapStreamController.add(event.data);
//         _notificationStreamController.add(event.data);
//       }
//     });
//   }

//   Future<String?> getDeviceToken({
//     required IAuthDao authDao,
//   }) async {
//     if (Platform.isIOS) {
//       String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
//       if (apnsToken == null) {
//         log('APNs token not available, retrying after 5 seconds');
//         await Future<void>.delayed(const Duration(seconds: 5));
//         apnsToken = await FirebaseMessaging.instance.getAPNSToken();
//         if (apnsToken == null) {
//           log('Failed to retrieve APNs token after retry');
//           return null; // Exit if APNs token is still null
//         }
//       }
//       log('APNs token: $apnsToken');
//     }

//     // Get FCM token
//     final String? deviceToken = await FirebaseMessaging.instance.getToken();
//     if (deviceToken == null) {
//       log('Failed to retrieve FCM token');
//       return null;
//     }

//     try {
//       await authDao.deviceToken.setValue(deviceToken);
//       log('Device token stored successfully: $deviceToken');
//     } catch (e) {
//       log('Failed to store device token: $e');
//     }

//     return deviceToken;
//   }

//   // Future<void> _requestPermissionToNotifications(
//   //   FirebaseMessaging messaging,
//   // ) async {
//   //   final NotificationSettings settings = await messaging.requestPermission();

//   //   print('User granted permission: ${settings.authorizationStatus}');

//   //   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//   //     if (kDebugMode) {
//   //       print('User granted permission');
//   //     }
//   //   } else if (settings.authorizationStatus ==
//   //       AuthorizationStatus.provisional) {
//   //     if (kDebugMode) {
//   //       print('User granted provisional permission');
//   //     }
//   //   } else {
//   //     if (kDebugMode) {
//   //       print('User declined or has not accepted permission');
//   //     }
//   //   }
//   // }

//   Future<void> subscribeToTopic({
//     required String topic,
//   }) async {
//     try {
//       await FirebaseMessaging.instance.subscribeToTopic('push_$topic');
//     } catch (e) {
//       log('$e', name: _tag);
//     }
//   }

//   Future<void> unsubscribeFromTopic({
//     required String topic,
//   }) async {
//     try {
//       await FirebaseMessaging.instance.unsubscribeFromTopic('push_$topic');
//     } catch (e) {
//       log('$e', name: _tag);
//     }
//   }
// }
