import 'package:flutter/services.dart';
import 'config/helper/storage_helper.dart';
import 'package:technician/utils/export_files.dart';
import 'main_app.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final navigatorContext = navigatorKey.currentContext;

myMainApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageHelper().init();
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


