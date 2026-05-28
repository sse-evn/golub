import 'dart:developer';
import 'dart:convert';
import 'dart:typed_data';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log('📩 Background message received: ${message.data}', name: 'BackgroundMessaging');

  if (message.data['type'] == 'video_call_started') {
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    final androidDetails = AndroidNotificationDetails(
      'call_channel_v2',
      'Входящие звонки',
      channelDescription: 'Уведомления для входящих видеозвонков',
      importance: Importance.max,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
      playSound: true,
      sound: const UriAndroidNotificationSound("content://settings/system/ringtone"),
      audioAttributesUsage: AudioAttributesUsage.notificationRingtone,
      enableVibration: true,
      fullScreenIntent: false,
      category: AndroidNotificationCategory.call,
      additionalFlags: Int32List.fromList(<int>[4]), // FLAG_INSISTENT
      actions: <AndroidNotificationAction>[
        const AndroidNotificationAction(
          'decline',
          'Отклонить',
          showsUserInterface: true,
        ),
        const AndroidNotificationAction(
          'accept',
          'Принять',
          showsUserInterface: true,
        ),
      ],
    );

    const iosDetails = DarwinNotificationDetails(
      presentSound: true,
      presentAlert: true,
      presentBadge: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
      categoryIdentifier: 'incoming_call',
    );

    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await flutterLocalNotificationsPlugin.show(
      message.data.hashCode,
      'Входящий вызов',
      'Ожидает ответа...',
      details,
      payload: jsonEncode(message.data),
    );
  }
}
