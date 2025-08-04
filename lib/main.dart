import 'package:flutter/services.dart';
import 'config/helper/storage_helper.dart';
import 'package:technician/utils/export_files.dart';
import 'main_app.dart';
import 'network_manager/auth_device_data.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final navigatorContext = navigatorKey.currentContext;

final GlobalKey<ScaffoldMessengerState> snackbarKey = GlobalKey<ScaffoldMessengerState>();
final GlobalKey<NavigatorState> navigatorKeyValue = GlobalKey<NavigatorState>();


myMainApp() async {
  WidgetsFlutterBinding.ensureInitialized();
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


