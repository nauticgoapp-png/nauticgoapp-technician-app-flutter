import 'package:technician/main_env/config_file.dart';


class EnvHelper {
  EnvHelper._();
  static final EnvHelper instance = EnvHelper._();
  factory EnvHelper (){return instance;}


  static String baseUrl = AppEnvironment.baseUrl;
  static  String imageUrlBaseUrl = '${AppEnvironment.baseUrl}/files/';
  static  String iosGcpKey = 'AIzaSyBWRbYiBHLhtmez-jXIzviOY7MlZvia6Pg';
  static  String androidGcpKey = 'AIzaSyA2NE7jXM0y_u9wLYaCLyc1tElZCWjFgLw';

  //       googleApiKey: Platform.isAndroid
//             ? 'AIzaSyA2NE7jXM0y_u9wLYaCLyc1tElZCWjFgLw'
//             : 'AIzaSyBWRbYiBHLhtmez-jXIzviOY7MlZvia6Pg',
}