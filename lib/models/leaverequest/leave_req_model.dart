
class LeaveReqModel{
  String? message;
  List<Data>? data;

  LeaveReqModel(
      {this.message,
        this.data,
      });

  LeaveReqModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['LEAVEREQUEST_EMPLOYEE'] != null) {
      data = <Data>[];
      json['LEAVEREQUEST_EMPLOYEE'].forEach((v) {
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
  String?leave_type;
  String?start_date;
  String?end_date;
  int?days;

  Data({
    this.doc_no,
    this.days,
    this.status,
    this.leave_type,
    this.start_date,
    this.end_date,
  });

  Data.fromJson(Map<String, dynamic> json) {
    doc_no = json['DOCNO'];
    days = json['NOOFDAYES'];
    status = json['LEAVE_STATUS'];
    leave_type = json['LEAVETYPE'];
    start_date = json['STARTDATE'];
    end_date = json['ENDDATE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DOCNO'] = this.doc_no;
    data['NOOFDAYES'] = this.days;
    data['LEAVE_STATUS'] = this.status;
    data['LEAVETYPE'] = this.leave_type;
    data['STARTDATE'] = this.start_date;
    data['ENDDATE'] = this.end_date;
    return data;
  }
}