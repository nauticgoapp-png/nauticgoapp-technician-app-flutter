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
  static String dashboardAssignSosEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/sos';

  static String assignTicketDetailsEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets/';


  //------- setting page api -----

 static String availablityProfileEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/technician-profile-availability';
 // static String serviceStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/technician-profile-availability';
 static String serviceStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets/service';
 static String updateStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets';
 static String ticketAcceptAndDeclinedEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets';
 static String ticketListEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets';
 static String updateInvoiceEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs/tickets';

 static String invoiceListingEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/invoices';
 static String invoiceSingleViewEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/jobs';
 static String invoiceSummeryEndpoint = '$apiBaseUrl$apiBaseVersionUrl//technician/invoices/summary';
 static String paymentStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/invoices/payment-status';
 static String availablityStatusEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/account-setting/technician-availability';
 static String notificationLogEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/notification/fetchNotificationList';
  static String prefEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/notification/getPrefrenceDefault';
  static String prefSubEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/notification/update-notification-preference';
  static String contactListingEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/contact-support/list';
  static String contactSubmitEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/contact-support';
  static String confirmDisputeEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/invoices/dispute';
  static String sendRMEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/invoices/reminder';
  static String serviceHistoryEndpoint = '$apiBaseUrl$apiBaseVersionUrl/technician/service-history/list';


  //---- char room ----

  static String chatRoomListEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/chats/message/list';
  static String sendMessageEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/chats/message/create';
  static String chatListingEndPoint ='$apiBaseUrl$apiBaseVersionUrl/technician/chats/room/list';


}