import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:technician/config/helper/storage_helper.dart';

class PushNotification {
  Future<bool> requestPermission() async {
    // NotificationSettings settings = await messaging.requestPermission();
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      // debugPrint('Notification permission granted.');
      StorageHelper().setNotificationPermission(value: true);
      return true;
    } else {
      // debugPrint('Notification permission denied. Opening app settings...');
      StorageHelper().setNotificationPermission(value: false);
      return false;
    }
  }

  final _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final _androidChannel = const AndroidNotificationChannel(
    'nauticGo_partner', // id
    'nauticGo_partner Notifications', // title
    importance: Importance.max,
  );

  Future<String> getDeviceToken() async {
    try{
      String fcmToken = "not have token";
      if (Platform.isIOS) {
        String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        if (apnsToken != null) {
          fcmToken = await FirebaseMessaging.instance.getToken()??"";
        } else {
          await Future<void>.delayed(const Duration(seconds: 1));
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          if (apnsToken != null) {
            fcmToken = await FirebaseMessaging.instance.getToken()??"";
          }
        }
      } else {
        fcmToken = await FirebaseMessaging.instance.getToken()??"";
      }
      print('FCM TOKEN IS:==============> ${fcmToken}');
      return fcmToken;
    }catch (e){
      return "not have token";
    }
  }

  notificationHandler() {
    _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);
  }

  Future<void> init(BuildContext context) async {
    _initFcm(context);
    if (context.mounted) await _initLocalNotifications(context);
  }

  _initFcm(BuildContext context) {
    FirebaseMessaging.instance.getInitialMessage().then((message) {

      final data = message?.data;
      final notification = message?.notification;
      // print("TAP: title ========> ${notification?.title}, body ========> ${notification?.body}, data ==========> $data");

      if (message != null && context.mounted) {
        // _onTapNotification(context, message.data);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      // if (context.mounted) _onTapNotification(context, event.data);
    });
    if (Platform.isAndroid) {
      FirebaseMessaging.onMessage.listen((event) {
        // print('🔔 Foreground message received title:=======> ${event.notification?.title}');
        // print('🔔 Foreground message received body:=======> ${event.notification?.body}');
        showLocalNotification(event);
      });
    }
  }

  Future<void> _initLocalNotifications(BuildContext context) async {
    _flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          )),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload != null) {
          // _onTapNotification(context, jsonDecode(response.payload!));
        }
      },
    );
  }

  void showLocalNotification(RemoteMessage event) async{
    final notification = event.notification;
    final data = event.data;
    final title = notification?.title;
    final body = notification?.body;

    if (title != null && body != null) {
      _flutterLocalNotificationsPlugin.show(
          DateTime.now().microsecondsSinceEpoch ~/ 1000000,
          title,
          body,
          NotificationDetails(
              android: AndroidNotificationDetails(
                _androidChannel.id,
                _androidChannel.name,
                importance: Importance.max,
                priority: Priority.high,
              )
          ),
          payload: jsonEncode(data));

    }
  }

//
//   static void _onTapNotification (BuildContext context, Map<String, dynamic> data){
//     // printValue(tag: "This is notification Data:", data.toString());
//     // printValue(tag: "This is notification Data title:", data["title"].toString());
//     // printValue(tag: "This is notification Data type:", data["type"].toString());
//     var id = data['id'].toString()??"";
//     switch (data['type']) {
//       case "challenge":
//         Navigator.pushNamed(
//           context,
//           RouteName.challengeDetail,
//           arguments: {"id": id},
//         );
//         // String messageNotification = data['messageNotification'];
//         // Map<String, dynamic> notificationJson = jsonDecode(messageNotification);
//         // UserRequestDataModal? bookingModel = UserRequestDataModal.fromJson(notificationJson);
//         // printValue(tag: "bookingModel++id:",bookingModel.sId);
//         // print("notificationJson========>${notificationJson}");
//         break;
//       case "reward":
//         Navigator.pushNamed(
//             navigatorKey.currentContext!,
//             RouteName.bottomBarTabs,
//             arguments: {"id": id});
//         break;
//
//       default:
//         Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
//     }
//
//     if(data['type'] == "3") {
//       // print('on Tap cancel or reject notification');
//     }
//   }
}

