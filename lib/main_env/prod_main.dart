import 'package:flutter/cupertino.dart';
import 'package:technician/main.dart';
import 'config_file.dart';

void main () async{
  WidgetsFlutterBinding.ensureInitialized();
  AppEnvironment.setUpEnv(Environment.prod);
  myMainApp();
}

