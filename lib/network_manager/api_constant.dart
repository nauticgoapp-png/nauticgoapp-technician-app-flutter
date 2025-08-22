import 'package:technician/main_env/config_file.dart';
import '../config/helper/EnvHelper.dart';

class ApiConstant {
  ApiConstant._();
  static final ApiConstant apiConstant = ApiConstant._();

  factory ApiConstant (){
    return apiConstant;
  }

  static String apiBaseUrl = '${EnvHelper.baseUrl}/api';
  static String apiBaseVersionUrl = '/v1';
  static  String imageUrlBaseUrl = '${AppEnvironment.baseUrl}/files/';

  /// API Urls
  static String loginEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/login';
  static String verifyOtpEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/verify-otp';

  //-------- auth keys -----
  static String resetPasswordEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/reset-password';
  static String resendOtpEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/resend-otp';
  static String forgotPasswordEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/forget-password';
  static String logOutEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/auth/logout';
  static String changePasswordEndPoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/change-password';

  //------ setting api ----
  static String staticEndPoint ='$apiBaseUrl$apiBaseVersionUrl/user/static-content/list';
  static String staticPrivacyEndPoint ='$apiBaseUrl$apiBaseVersionUrl/user/static-content/list?type=privacy';


  //-------dashboard api------
  static String dashboardMatrixEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/jobs/dashboard-metrics';
  static String dashboardAssignJobEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/jobs/dashboard-available';

  static String assignTicketDetailsEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets/';


  //------- setting page api -----

 static String availablityProfileEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/technician-profile-availability';
 // static String serviceStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/technician-profile-availability';
 static String serviceStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets/service';




}