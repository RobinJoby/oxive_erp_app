
class DeliveryacceptModel{
  String? message;
  List<Data>? data;

  DeliveryacceptModel(
      {this.message,
        this.data,
      });

  DeliveryacceptModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PR_DELIVERY_NOTE_DISPLAY_VW'] != null) {
      data = <Data>[];
      json['PR_DELIVERY_NOTE_DISPLAY_VW'].forEach((v) {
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
  String?product_description;
  String?station_name;
  double?deliver_qty;
  String?url;
  int?finyrID;

  Data({
    this.dn_no,
    this.dn_date,
    this.project_name,
    this.product_description,
    this.station_name,
    this.deliver_qty,
    this.url,
    this.finyrID
  });

  Data.fromJson(Map<String, dynamic> json) {
    dn_no = json['PR_DLYN_DN_NO'];
    dn_date = json['PR_DLYN_DN_DATE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    station_name = json['TECH_PM_PRODUCT_CODE'];
    deliver_qty = json['PR_DLYN_APPROVED_QTY'];
    url = json['DN_FILE_PATH'];
    finyrID = json['AD_FIN_FINYRID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PR_DLYN_DN_NO'] = this.dn_no;
    data['PR_DLYN_DN_DATE'] = this.dn_date;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['TECH_PM_PRODUCT_CODE'] = this.station_name;
    data['PR_DLYN_APPROVED_QTY'] = this.deliver_qty;
    data['DN_FILE_PATH'] = this.url;
    data['AD_FIN_FINYRID'] = this.finyrID;
    return data;
  }
}