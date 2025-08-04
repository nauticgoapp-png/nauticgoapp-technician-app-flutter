class OtpVerificationModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;
  List<Errors>? errors;

  OtpVerificationModel({
    this.success,
    this.statusCode,
    this.codeMessage,
    this.message,
    this.data,
    this.errors,
  });

  OtpVerificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    if (json['errors'] != null) {
      errors = List<Errors>.from(json['errors'].map((e) => Errors.fromJson(e)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    result['success'] = success;
    result['statusCode'] = statusCode;
    result['codeMessage'] = codeMessage;
    result['message'] = message;
    result['data'] = data?.toJson();
    if (errors != null) {
      result['errors'] = errors!.map((e) => e.toJson()).toList();
    }
    return result;
  }
}

class Errors {
  String? field;
  String? message;

  Errors({this.field, this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    field = json['field'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    return {
      'field': field,
      'message': message,
    };
  }
}

class Data {
  String? userId;
  String? email;
  String? accessToken;
  String? refreshToken;

  Data({
    this.userId,
    this.email,
    this.accessToken,
    this.refreshToken,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    email = json['email'];
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'email': email,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}
