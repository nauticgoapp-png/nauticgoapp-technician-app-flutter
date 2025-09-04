import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'config/helper/storage_helper.dart';
import 'package:technician/utils/export_files.dart';
import 'main_app.dart';
import 'network_manager/auth_device_data.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final navigatorContext = navigatorKey.currentContext;

final GlobalKey<ScaffoldMessengerState> snackbarKey = GlobalKey<ScaffoldMessengerState>();
final GlobalKey<NavigatorState> navigatorKeyValue = GlobalKey<NavigatorState>();


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {}


myMainApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  if(Platform.isAndroid){
    await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: 'AIzaSyA2NE7jXM0y_u9wLYaCLyc1tElZCWjFgLw',
          appId: '1:285093307415:android:b6df1f04e9008aa159a852',
          messagingSenderId: '285093307415',
          projectId: 'nauticgo01'),
    );
  }
  else {
    await Firebase.initializeApp();
  }
  // iOS notification permission
  await FirebaseMessaging.instance.requestPermission();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // Foreground display options (iOS)
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  await StorageHelper().init();
  await UserAuthenticationApis().getId();


  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    // for iOS
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}











// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// final navigatorContext = navigatorKey.currentContext;
// final GlobalKey<ScaffoldState> scaffoldKey =  GlobalKey<ScaffoldState>();
// BuildContext? globalHandContext = scaffoldKey.currentContext;
//
//
// myMainApp() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await StorageHelper().init();
//   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//     statusBarColor: Colors.transparent,
//     statusBarIconBrightness: Brightness.dark,
//     statusBarBrightness: Brightness.light,
//     // for iOS
//     systemNavigationBarColor: Colors.white,
//     systemNavigationBarIconBrightness: Brightness.dark,
//   ));
//   runApp(const MyApp());
// }


