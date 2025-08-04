import 'package:technician/model/auth_model/login_model.dart';
import 'package:technician/model/auth_model/otp_verification_model.dart';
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




}