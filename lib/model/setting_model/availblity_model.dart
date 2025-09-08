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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['availability'] = this.availability;
    if (this.serviceCategories != null) {
      data['serviceCategories'] =
          this.serviceCategories!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['isSelected'] = this.isSelected;
    return data;
  }
}


