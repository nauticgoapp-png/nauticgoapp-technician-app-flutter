import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:technician/config/helper/storage_helper.dart';

class PushNotification {
  final _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final _androidChannel = const AndroidNotificationChannel(
    'nauticGo_partner',
    'nauticGo_partner Notifications',
    importance: Importance.max,
  );

  Future<bool> requestPermission() async {
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      StorageHelper().setNotificationPermission(value: true);
      return true;
    } else {
      StorageHelper().setNotificationPermission(value: false);
      return false;
    }
  }

  Future<String> getDeviceToken() async {
    try {
      String? fcmToken;

       await requestPermission();

       if (Platform.isIOS) {
        String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();

         if (apnsToken == null) {
          await Future.delayed(const Duration(seconds: 3));
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        }

         if (apnsToken != null) {
          fcmToken = await FirebaseMessaging.instance.getToken();
        }
      } else {
         fcmToken = await FirebaseMessaging.instance.getToken();
      }

      // print('FCM TOKEN IS:==============> ${fcmToken ?? "not have token"}');
      return fcmToken ?? "not have token";
    } catch (e) {
      return "not have token";
    }
  }

  void notificationHandler() {
    if (Platform.isAndroid) {
      _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_androidChannel);
    }
  }

  Future<void> init(BuildContext context) async {
    _initFcm(context);
    if (context.mounted) await _initLocalNotifications(context);
  }

  void _initFcm(BuildContext context) {
     FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null && context.mounted) {
        _handleNotificationTap(context, message.data);
      }
    });

     FirebaseMessaging.onMessageOpenedApp.listen((event) {
       if (context.mounted) {
        _handleNotificationTap(context, event.data);
      }
    });

     FirebaseMessaging.onMessage.listen((event) {
      // print('Foreground message received:----->  ${event.notification?.title}');
      showLocalNotification(event);
    });
  }

  Future<void> _initLocalNotifications(BuildContext context) async {
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) {
        if (response.payload != null && context.mounted) {
          try {
            final data = jsonDecode(response.payload!);
            _handleNotificationTap(context, data);
          } catch (e) {
            // print('Error parsing notification payload:------>  $e');
          }
        }
      },
    );
  }

  void showLocalNotification(RemoteMessage event) async {
    final notification = event.notification;
    final data = event.data;
    final title = notification?.title;
    final body = notification?.body;

    if (title != null && body != null) {
      NotificationDetails notificationDetails;

      if (Platform.isAndroid) {
        notificationDetails = NotificationDetails(
          android: AndroidNotificationDetails(
            _androidChannel.id,
            _androidChannel.name,
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
        );
      } else {
        notificationDetails = const NotificationDetails(
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        );
      }

      await _flutterLocalNotificationsPlugin.show(
        DateTime.now().microsecondsSinceEpoch ~/ 1000000,
        title,
        body,
        notificationDetails,
        payload: jsonEncode(data),
      );
    }
  }

  void _handleNotificationTap(BuildContext context, Map<String, dynamic> data) {
    // Implement your navigation logic here
    print('Notification tapped with data:========> $data');
    // Example: Navigator.pushNamed(context, '/notification-screen', arguments: data);
  }
}


