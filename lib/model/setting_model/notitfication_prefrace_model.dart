class PrefrenceModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  PrefrenceModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  PrefrenceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['statusCode'] = this.statusCode;
    data['codeMessage'] = this.codeMessage;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Preferences? preferences;
  String? technicianId;
  bool? isDefault;
  String? message;

  Data({this.preferences, this.technicianId, this.isDefault, this.message});

  Data.fromJson(Map<String, dynamic> json) {
    preferences = json['preferences'] != null
        ? new Preferences.fromJson(json['preferences'])
        : null;
    technicianId = json['technicianId'];
    isDefault = json['isDefault'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.preferences != null) {
      data['preferences'] = this.preferences!.toJson();
    }
    data['technicianId'] = this.technicianId;
    data['isDefault'] = this.isDefault;
    data['message'] = this.message;
    return data;
  }
}

class Preferences {
  bool? jobAssignments;
  bool? ticketUpdates;
  bool? adminMessages;
  bool? invoicingNotifications;

  Preferences(
      {this.jobAssignments,
        this.ticketUpdates,
        this.adminMessages,
        this.invoicingNotifications});

  Preferences.fromJson(Map<String, dynamic> json) {
    jobAssignments = json['jobAssignments'];
    ticketUpdates = json['ticketUpdates'];
    adminMessages = json['adminMessages'];
    invoicingNotifications = json['invoicingNotifications'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobAssignments'] = this.jobAssignments;
    data['ticketUpdates'] = this.ticketUpdates;
    data['adminMessages'] = this.adminMessages;
    data['invoicingNotifications'] = this.invoicingNotifications;
    return data;
  }
}

class PrefrenceSubmitModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  PrefrenceSubmitData? data;

  PrefrenceSubmitModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  PrefrenceSubmitModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? new PrefrenceSubmitData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['statusCode'] = this.statusCode;
    data['codeMessage'] = this.codeMessage;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class PrefrenceSubmitData {
  Preferences? preferences;
  String? technicianId;
  String? updatedAt;

  PrefrenceSubmitData({this.preferences, this.technicianId, this.updatedAt});

  PrefrenceSubmitData.fromJson(Map<String, dynamic> json) {
    preferences = json['preferences'] != null
        ? new Preferences.fromJson(json['preferences'])
        : null;
    technicianId = json['technicianId'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.preferences != null) {
      data['preferences'] = this.preferences!.toJson();
    }
    data['technicianId'] = this.technicianId;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

// class Preferences {
//   bool? jobAssignments;
//   bool? ticketUpdates;
//   bool? adminMessages;
//   bool? invoicingNotifications;
//
//   Preferences(
//       {this.jobAssignments,
//         this.ticketUpdates,
//         this.adminMessages,
//         this.invoicingNotifications});
//
//   Preferences.fromJson(Map<String, dynamic> json) {
//     jobAssignments = json['jobAssignments'];
//     ticketUpdates = json['ticketUpdates'];
//     adminMessages = json['adminMessages'];
//     invoicingNotifications = json['invoicingNotifications'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['jobAssignments'] = this.jobAssignments;
//     data['ticketUpdates'] = this.ticketUpdates;
//     data['adminMessages'] = this.adminMessages;
//     data['invoicingNotifications'] = this.invoicingNotifications;
//     return data;
//   }
// }
