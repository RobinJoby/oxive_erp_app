class PassportreqapprModel {
  String? message;
  List<Data>? data;

  PassportreqapprModel(
      {this.message,
        this.data,
      });

  PassportreqapprModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PASSPORTREQUEST_APPROVAL_EMPLOYEE'] != null) {
      data = <Data>[];
      json['PASSPORTREQUEST_APPROVAL_EMPLOYEE'].forEach((v) {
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

  String?status;
  String?req_type;
  String?start_date;
  String?end_date;
  String?doc_no;
  double?days;

  Data({
    this.status,
    this.req_type,
    this.start_date,
    this.end_date,
    this.days,
    this.doc_no,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['STATUS'];
    req_type = json['HR_RM_REASON_DESC'];
    start_date = json['HR_PPT_REQ_FROM'];
    end_date = json['HR_PPT_REQ_TO'];
    days = json['DAYS'];
    doc_no = json['DOCNO'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STATUS'] = this.status;
    data['HR_RM_REASON_DESC'] = this.req_type;
    data['HR_PPT_REQ_FROM'] = this.start_date;
    data['HR_PPT_REQ_TO'] = this.end_date;
    data['DAYS'] = this.days;
    data['DOCNO'] = this.doc_no;
    return data;
  }
}