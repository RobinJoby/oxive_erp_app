class ProjectModel {
  String? message;
  List<Data>? data;

  ProjectModel(
      {this.message,
        this.data,
      });

  ProjectModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['SL_ENQUIRY_MASTER'] != null) {
      data = <Data>[];
      json['SL_ENQUIRY_MASTER'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Data {
  String? customer_code;
  String? project_code;
  String? project_name;
  String? enquiry_num;
  String? br_code;
  String? location_name;

  Data({
    this.customer_code,
    this.project_code,
    this.project_name,
    this.enquiry_num,
    this.br_code,
    this.location_name,
  });

  Data.fromJson(Map<String, dynamic> json) {
    customer_code = json['SALES_CUS_CUSTOMER_CODE'];
    project_code = json['SALES_PM_PROJECT_CODE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    enquiry_num = json['SALES_INQM_ENQUIRY_NO'];
    br_code = json['AD_BR_CODE'];
    location_name = json['SALES_LM_LOCATION_NAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SALES_CUS_CUSTOMER_CODE'] = this.customer_code;
    data['SALES_PM_PROJECT_CODE'] = this.project_code;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['SALES_INQM_ENQUIRY_NO'] = this.enquiry_num;
    data['AD_BR_CODE'] = this.br_code;
    data['SALES_LM_LOCATION_NAME'] = this.location_name;
    return data;
  }
  @override
  String toString() {
    return project_name!;
  }
}