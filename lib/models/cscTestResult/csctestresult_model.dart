class CsctestresultModel {
  String? message;
  List<Data>? data;

  CsctestresultModel(
      {
        this.message,
        this.data,
      });

  CsctestresultModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['TECH_CSC_TEST_ENTRY'] != null) {
      data = <Data>[];
      json['TECH_CSC_TEST_ENTRY'].forEach((v) {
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

  String?dn_no;
  String?dn_date;
  String?project_name;
  String?cus_name;
  String?product_code;
  String?product_description;
  String?pending_testCount;
  String?file_path;

  Data({
    this.dn_no,
    this.dn_date,
    this.project_name,
    this.cus_name,
    this.product_description,
    this.product_code,
    this.pending_testCount,
    this.file_path,
  });

  Data.fromJson(Map<String, dynamic> json) {
    dn_no = json['TECH_CSCTE_TICKET_NO'];
    dn_date = json['PR_DLYN_DN_DATE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    cus_name = json['SALES_CUS_CUSTOMER_NAME'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    pending_testCount = json['PENDINGTESTCOUNT'];
    file_path = json['TECH_CSCTE_FILE_PATH'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TECH_CSCTE_TICKET_NO'] = this.dn_no;
    data['PR_DLYN_DN_DATE'] = this.dn_date;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['SALES_CUS_CUSTOMER_NAME'] = this.cus_name;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['PENDINGTESTCOUNT'] = this.pending_testCount;
    data['TECH_CSCTE_FILE_PATH'] = this.file_path;
    return data;
  }
}