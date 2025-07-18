import 'package:flutter/cupertino.dart';
import 'package:technician/main.dart';
import 'config_file.dart';
main () async{
  WidgetsFlutterBinding.ensureInitialized();
  AppEnvironment.setUpEnv(Environment.dev);
  myMainApp();
}

