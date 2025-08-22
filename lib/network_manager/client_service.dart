import 'package:technician/model/auth_model/login_model.dart';
import 'package:technician/model/auth_model/otp_verification_model.dart';
import 'package:technician/model/home_model/assign_job_model.dart';
import 'package:technician/model/home_model/metrix_model.dart';
import 'package:technician/model/setting_model/availblity_model.dart';
import 'package:technician/model/setting_model/static_page_model.dart';
import 'package:technician/model/ticket_model/assign_ticket_detail_model.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import '../config/helper/storage_helper.dart';
import 'api_constant.dart';
import 'http_helper.dart';

class ClientRequest {
  static final ClientRequest getInstance = ClientRequest._internal();
  ClientRequest._internal();

  factory ClientRequest() {
    return getInstance;
  }

  static final HttpHelper _httpHelper = HttpHelper();


  static Future<LoginModel> loginApi({required String reqBody}) async {
    var result = await _httpHelper.post(url: ApiConstant.loginEndPoint, body: reqBody);
    return LoginModel.fromJson(result);
  }


  //-----reset password api----

  static Future<dynamic> resetPasswordApi(params) async {
    var result = await _httpHelper.put(url: '${ApiConstant.resetPasswordEndPoint}/${StorageHelper().getResetPasswordToken()}', body: params);
    return result;
  }




  //-----forgot password api----

  static Future<dynamic> forgotPasswordApi(params) async {
    var result = await _httpHelper.post(url: ApiConstant.forgotPasswordEndPoint, body: params);
    return result;
  }


  //-----otp resend otp api----

  static Future<dynamic> resendOtp(params) async {
    var result = await _httpHelper.post(url: ApiConstant.resendOtpEndPoint, body: params);
    return result;
  }


  //-----otp verification api----

  static Future<OtpVerificationModel> verifyOtp(params) async {
    var result = await _httpHelper.post(url: ApiConstant.verifyOtpEndPoint, body: params);
    return OtpVerificationModel.fromJson(result);
  }


  //------------ change password ------
  static Future<dynamic> changePasswordApi(params) async {
    var result = await _httpHelper.patch(url: ApiConstant.changePasswordEndPoint, body: params,isRequireAuthorization: true);
    return result;
  }



  //-----logout  api----

  static Future<dynamic> logoutApi(params) async {
    var result = await _httpHelper.post(url: ApiConstant.logOutEndPoint, body: params, isRequireAuthorization: true);
    return result;
  }


  //-----static pages api----

  static Future<StaticPageModel> staticPageApi({String? type}) async {
    var result = await _httpHelper.get(url: '${ApiConstant.staticEndPoint}?type=${type??'terms'}', isRequireAuthorization: true);
    return StaticPageModel.fromJson(result);
  }


  //-----dashboard api----

  static Future<MatrixModel> dashboardMatrixModule({String? type}) async {
    var result = await _httpHelper.get(url: ApiConstant.dashboardMatrixEndPoint, isRequireAuthorization: true);
    return MatrixModel.fromJson(result);
  }

  static Future<AssignedJobModel> assignedJobModule({page,limit}) async {
    var result = await _httpHelper.get(url: '${ApiConstant.dashboardAssignJobEndPoint}?page=1&limit=100', isRequireAuthorization: true);
    return AssignedJobModel.fromJson(result);
  }

  static Future<TicketDetailModel> assignedTicketDetailsModule({String? ticketId}) async {
    var result = await _httpHelper.get(url: '${ApiConstant.assignTicketDetailsEndPoint}$ticketId', isRequireAuthorization: true);
    return TicketDetailModel.fromJson(result);
  }


  //-----setting api -------

  static Future<AvailabilityModel> availableProfileModule() async {
    var result = await _httpHelper.get(url: ApiConstant.availablityProfileEndpoint, isRequireAuthorization: true);
    return AvailabilityModel.fromJson(result);
  }


  //--- service status ---


  static Future<StatusModel> serviceStatusModule(String? sid) async {return StatusModel.fromJson(await _httpHelper.get(url: "${ApiConstant.serviceStatusEndpoint}/$sid", isRequireAuthorization: true));}



}