import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz; 
import 'package:intl/intl.dart';

class NotificationMapService {
  static final NotificationMapService _notificationMapService = NotificationMapService._internal();
  factory NotificationMapService() => _notificationMapService;
  NotificationMapService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    tz.initializeTimeZones();
    final timeZoneName = DateTime.now().timeZoneName;
    try {
      tz.setLocalLocation(tz.getLocation(timeZoneName));
    } catch (e) {
      tz.setLocalLocation(tz.UTC);
    }

    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_notification');

    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
     );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
     );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: onNotificationResponse
    );
  }

  void onDidReceiveLocalNotification(
      int id,
      String? title,
      String? body,
      String? payload,
      ) {
     print('Notification received:-------> $title');
  }

  void onNotificationResponse(NotificationResponse notificationResponse) {
     print('Notification tapped:-----> ${notificationResponse.payload}');

     // if (notificationResponse.payload != null) {
     //   final uri = Uri.parse('dummy://dummy.com?' + notificationResponse.payload!);
     //   print('uri------$uri');
     //   final screenType = uri.queryParameters['screenType'];
     //   final latLngString = uri.queryParameters['latLng'];
     //
     //   if (screenType != null && latLngString != null) {
     //     final latLngData = latLngString.split(',');
     //     final lat = double.parse(latLngData[0]);
     //     final lng = double.parse(latLngData[1]);
     //     GoRouter.of(context as BuildContext).goNamed(
     //       RoutePath.navigateToLocationScreen,
     //       queryParameters: {'screenType': LatLng(lat, lng)},
     //     );
     //    }
     // }
  }

  Future<void> showTechnicianUpdateNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'technician_update_channel',
      'Technician Updates',
      channelDescription: 'Notifications for technician location updates',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
      ticker: 'ticker',
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformChannelSpecifics,
      payload: payload,
    );
  }

  Future<void> scheduleTechnicianUpdateNotification({
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
  }) async {
     final localTimeZone = tz.local;
    final scheduledTZDateTime = tz.TZDateTime.from(scheduledTime, localTimeZone);

    await flutterLocalNotificationsPlugin.zonedSchedule(
      0,
      title,
      body,
      scheduledTZDateTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'technician_update_channel',
          'Technician Updates',
          channelDescription: 'Notifications for technician location updates',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      // androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload, androidScheduleMode: AndroidScheduleMode.exact,
    );
  }

  // Helper method to format time for display
  String formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return DateFormat.yMd().add_jm().format(dateTime);
    }
  }
}

