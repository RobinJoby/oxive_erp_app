class LevreqapprModel {
  String? message;
  List<Data>? data;

  LevreqapprModel(
      {this.message,
        this.data,
      });

  LevreqapprModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['LEAVEREQUEST_APPROVAL'] != null) {
      data = <Data>[];
      json['LEAVEREQUEST_APPROVAL'].forEach((v) {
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

  String?emp_code;
  String?emp_name;
  String?leave_type;
  String?start_date;
  String?end_date;
  String?doc_no;
  String?remarks;
  int?days;

  Data({
    this.emp_code,
    this.emp_name,
    this.leave_type,
    this.start_date,
    this.end_date,
    this.days,
    this.doc_no,
    this.remarks,
  });

  Data.fromJson(Map<String, dynamic> json) {
    emp_code = json['EMPCODE'];
    emp_name = json['EMPLOYEE_NAME'];
    leave_type = json['LEAVETYPE'];
    start_date = json['STARTDATE'];
    end_date = json['ENDDATE'];
    days = json['NOOFDAYES'];
    doc_no = json['DOCNO'];
    remarks = json['REMARKS'] != null ? json['REMARKS'] : "" ;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EMPCODE'] = this.emp_code;
    data['EMPLOYEE_NAME'] = this.emp_name;
    data['LEAVETYPE'] = this.leave_type;
    data['STARTDATE'] = this.start_date;
    data['ENDDATE'] = this.end_date;
    data['NOOFDAYES'] = this.days;
    data['DOCNO'] = this.doc_no;
    data['REMARKS'] = this.remarks;
    return data;
  }
}