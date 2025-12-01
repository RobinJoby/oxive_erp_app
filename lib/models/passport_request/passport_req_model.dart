
class PassportReqModel{
  String? message;
  List<Data>? data;

  PassportReqModel(
      {this.message,
        this.data,
      });

  PassportReqModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PASSPORTREQUEST_EMPLOYEE'] != null) {
      data = <Data>[];
      json['PASSPORTREQUEST_EMPLOYEE'].forEach((v) {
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

  String?doc_no;
  String?status;
  String?req_type;
  String?reqfrom_date;
  String?reqto_date;
  double?days;

  Data({
    this.doc_no,
    this.days,
    this.status,
    this.req_type,
    this.reqfrom_date,
    this.reqto_date,
  });

  Data.fromJson(Map<String, dynamic> json) {
    doc_no = json['DOCNO'];
    days = json['DAYS'];
    status = json['STATUS'];
    req_type = json['HR_RM_REASON_DESC'];
    reqfrom_date = json['HR_PPT_REQ_FROM'];
    reqto_date = json['HR_PPT_REQ_TO'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DOCNO'] = this.doc_no;
    data['DAYS'] = this.days;
    data['STATUS'] = this.status;
    data['HR_RM_REASON_DESC'] = this.req_type;
    data['HR_PPT_REQ_FROM'] = this.reqfrom_date;
    data['HR_PPT_REQ_TO'] = this.reqto_date;
    return data;
  }
}