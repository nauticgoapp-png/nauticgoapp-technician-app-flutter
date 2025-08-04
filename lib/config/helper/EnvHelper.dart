import 'package:technician/main_env/config_file.dart';


class EnvHelper {
  EnvHelper._();
  static final EnvHelper instance = EnvHelper._();
  factory EnvHelper (){return instance;}


  static String baseUrl = AppEnvironment.baseUrl;
  static  String imageUrlBaseUrl = '${AppEnvironment.baseUrl}/files/';
}