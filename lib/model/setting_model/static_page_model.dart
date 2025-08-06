class StaticPageModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  StaticPageModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  StaticPageModel.fromJson(Map<String, dynamic> json) {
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
  List<PageContent>? pageContent;

  Data({this.pageContent});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['pageContent'] != null) {
      pageContent = <PageContent>[];
      json['pageContent'].forEach((v) {
        pageContent!.add(new PageContent.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (pageContent != null) {
      data['pageContent'] = pageContent!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PageContent {
  dynamic contentRaw;
  String? sId;
  String? title;
  String? slug;
  String? type;
  String? contentHTML;
  String? version;
  bool? isActive;
  String? createdBy;
  String? updatedBy;
  String? createdAt;
  String? updatedAt;
  int? iV;

  PageContent(
      {this.contentRaw,
        this.sId,
        this.title,
        this.slug,
        this.type,
        this.contentHTML,
        this.version,
        this.isActive,
        this.createdBy,
        this.updatedBy,
        this.createdAt,
        this.updatedAt,
        this.iV});

  PageContent.fromJson(Map<String, dynamic> json) {
    contentRaw = json['contentRaw'];
    sId = json['_id'];
    title = json['title'];
    slug = json['slug'];
    type = json['type'];
    contentHTML = json['contentHTML'];
    version = json['version'];
    isActive = json['isActive'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['contentRaw'] = contentRaw;
    data['_id'] = sId;
    data['title'] = title;
    data['slug'] = slug;
    data['type'] = type;
    data['contentHTML'] = contentHTML;
    data['version'] = version;
    data['isActive'] = isActive;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
