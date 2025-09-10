class AvailabilityModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  AvailabilityModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  AvailabilityModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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
  String? sId;
  bool? availability;
  List<ServiceCategories>? serviceCategories;

  Data({this.sId, this.availability, this.serviceCategories});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    availability = json['availability'];
    if (json['serviceCategories'] != null) {
      serviceCategories = <ServiceCategories>[];
      json['serviceCategories'].forEach((v) {
        serviceCategories!.add(new ServiceCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['availability'] = availability;
    if (serviceCategories != null) {
      data['serviceCategories'] =
          serviceCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ServiceCategories {
  String? sId;
  String? name;
  bool? isSelected;

  ServiceCategories({this.sId, this.name, this.isSelected});

  ServiceCategories.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    isSelected = json['isSelected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['isSelected'] = isSelected;
    return data;
  }
}


