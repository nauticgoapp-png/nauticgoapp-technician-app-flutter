import 'package:technician/model/auth_model/login_model.dart';
import 'package:technician/model/auth_model/otp_verification_model.dart';
import 'package:technician/model/chat_model/chat_listing_model.dart';
import 'package:technician/model/chat_model/user_chat_room_model.dart';
import 'package:technician/model/home_model/assign_job_model.dart';
import 'package:technician/model/home_model/assign_sos_model.dart';
import 'package:technician/model/home_model/metrix_model.dart';
import 'package:technician/model/invoice_model/invoice_detail_model.dart';
import 'package:technician/model/invoice_model/invoice_listing_model.dart';
import 'package:technician/model/invoice_model/payment_status_model.dart';
import 'package:technician/model/invoice_model/summary.dart';
import 'package:technician/model/invoice_model/update_invoice_model.dart';
import 'package:technician/model/setting_model/availblity_model.dart';
import 'package:technician/model/setting_model/contact_support_model.dart';
import 'package:technician/model/setting_model/notitfication_prefrace_model.dart';
import 'package:technician/model/setting_model/service_history.dart';
import 'package:technician/model/setting_model/static_page_model.dart';
import 'package:technician/model/ticket_model/assign_ticket_detail_model.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import 'package:technician/model/ticket_model/technician_job_model.dart';
import '../config/helper/storage_helper.dart';
import '../model/setting_model/notification_log_model/notification_log_model.dart';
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

  static Future<AssignedSosList> assignedSosModule({page,limit}) async {
    var result = await _httpHelper.get(url: '${ApiConstant.dashboardAssignSosEndPoint}?page=1&limit=100', isRequireAuthorization: true);
    return AssignedSosList.fromJson(result);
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
  static Future<dynamic> rejectModule({body, String? ticketId}) async {return await _httpHelper.patch(url: '${ApiConstant.ticketAcceptAndDeclinedEndpoint}/$ticketId/update',body: body, isRequireAuthorization: true);}
  static Future<dynamic> confirmDisputeModule({body, String? invoiceId}) async {return await _httpHelper.patch(
      url: '${ApiConstant.confirmDisputeEndpoint}/$invoiceId', body: body, isRequireAuthorization: true);}
static Future<dynamic> sendRmModule({String? invoiceId}) async {return await _httpHelper.get(
      url: '${ApiConstant.sendRMEndpoint}/$invoiceId',  isRequireAuthorization: true);}
static Future<ServiceHistoryModel> serviceHistoryModule() async {return ServiceHistoryModel.fromJson(await _httpHelper.get(url: ApiConstant.serviceHistoryEndpoint,  isRequireAuthorization: true));}

  static Future<UpdateInvoiceModel> invoiceModule({body, String? ticketId}) async {
    return UpdateInvoiceModel.fromJson(await _httpHelper.put(url: '${ApiConstant.updateInvoiceEndpoint}/$ticketId/update-invoice',
        body: body,
        isRequireAuthorization: true));
  }

  static Future<InvoiceListingModel> invoiceListingModule({page, limit}) async {
    var uri = "${ApiConstant.invoiceListingEndpoint}/list?page=${page??'1'}&limit=${limit??'6'}";
     return InvoiceListingModel.fromJson(await _httpHelper.get(url:uri, isRequireAuthorization: true));
  }

  static Future<dynamic> invoiceDetailsModule({String? sid}) async {
      return  await _httpHelper.get(url:'${ApiConstant.invoiceSingleViewEndpoint}/tickets/$sid/invoice',
          isRequireAuthorization: true);
  }

  static Future<InvoiceSummaryModel> invoiceSummaryModule({String? sid}) async {
      return InvoiceSummaryModel.fromJson(await _httpHelper.get(url:'${ApiConstant.invoiceSummeryEndpoint}/$sid',
          isRequireAuthorization: true));
  }

  static Future<PaymentStatusModel> paymentStatusModule({String? sid}) async {
      return PaymentStatusModel.fromJson(await _httpHelper.get(url:'${ApiConstant.paymentStatusEndpoint}/$sid',
          isRequireAuthorization: true));
  }



  static Future<dynamic> availableStatusModule({body}) async {
      var result = await _httpHelper.put(url: ApiConstant.availablityStatusEndpoint,
        body: body,
        isRequireAuthorization: true);
      return result;
  }


  static Future<NotificationLogModel> notificationLogModule() async {
      var result = await _httpHelper.get(url: ApiConstant.notificationLogEndpoint,
        isRequireAuthorization: true);
      return NotificationLogModel.fromJson(result);
  }

  static Future<ChatRoomModel> chatRoomModule({String? roomId}) async {return ChatRoomModel.fromJson(await _httpHelper.get(
      url: "${ApiConstant.chatRoomListEndPoint}/$roomId", isRequireAuthorization: true));}

  static Future<ChatRoomModel> sendModule({body}) async {return ChatRoomModel.fromJson(await _httpHelper.post(
      url: ApiConstant.sendMessageEndPoint, body: body, isRequireAuthorization: true));}


  static Future<ChatListingModel> chatListingModule({page,limit}) async {return ChatListingModel.fromJson(
      await _httpHelper.get(url: "${ApiConstant.chatListingEndPoint}?page=${page??'1'}&limit=${limit??'6'}", isRequireAuthorization: true));}


  static Future<PrefrenceModel> notificationPrefrenceModule() async {return PrefrenceModel.fromJson(
      await _httpHelper.get(url: ApiConstant.prefEndpoint, isRequireAuthorization: true));}
  static Future<ContactSupportResponse> supportModule() async {return ContactSupportResponse.fromJson(
      await _httpHelper.get(url: ApiConstant.contactListingEndpoint, isRequireAuthorization: true));}
  static Future<PrefrenceSubmitModel>  prefrenceSubmitModule({body}) async {return PrefrenceSubmitModel.fromJson(
      await _httpHelper.put(url: ApiConstant.prefSubEndpoint,body: body, isRequireAuthorization: true));}




  static Future<TechnicianJobModel> ticketListModule({
    String? type,
    int? page,
    int? limit,
    String? date,
    String? location,
    String? status,
  }) async {
    final queryParams = {
      'type': type ?? 'ticket',
      'page': (page ?? 1).toString(),
      'limit': (limit ?? 10).toString(),
      if (date != null && date.isNotEmpty) 'date': date,
      if (location != null && location.isNotEmpty) 'location': location,
      if (status != null && status.isNotEmpty) 'status': status,
    };
    final uri = Uri.parse(ApiConstant.ticketListEndpoint).replace(queryParameters: queryParams);

    return TechnicianJobModel.fromJson(
      await _httpHelper.get(
        url: uri.toString(),
        isRequireAuthorization: true,
      ),
    );
  }


}