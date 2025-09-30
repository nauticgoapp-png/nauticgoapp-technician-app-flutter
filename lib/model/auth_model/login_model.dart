class LoginModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  LoginModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['codeMessage'] = codeMessage;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  UserInfo? userInfo;
  String? accessToken;
  String? refreshToken;
  dynamic requiresConfirmation;
  dynamic hasActiveSessions;
  dynamic activeSessionCount;
  //affectedDevices
  dynamic message;


  Data({this.userInfo,
    this.accessToken,
    this.refreshToken,
    this.requiresConfirmation,
    this.hasActiveSessions,
    this.activeSessionCount,
    this.message,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userInfo = json['userInfo'] != null
        ? UserInfo.fromJson(json['userInfo'])
        : null;
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
    requiresConfirmation = json['requiresConfirmation'];
    hasActiveSessions = json['hasActiveSessions'];
    activeSessionCount = json['activeSessionCount'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userInfo != null) {
      data['userInfo'] = userInfo!.toJson();
    }
    data['accessToken'] = accessToken;
    data['refreshToken'] = refreshToken;
    data['requiresConfirmation'] = requiresConfirmation;
    data['hasActiveSessions'] = hasActiveSessions;
    data['activeSessionCount'] = activeSessionCount;
    data['message'] = message;
    return data;
  }
}

class UserInfo {
  String? sId;
  String? email;

  UserInfo({this.sId, this.email});

  UserInfo.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    return data;
  }
}
