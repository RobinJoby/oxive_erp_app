class DeliveryNoteModel {
  String? message;
  List<Data>? data;

  DeliveryNoteModel(
      {this.message,
        this.data,
      });

  DeliveryNoteModel.fromJson(Map<String, dynamic> json) {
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
  String?product_code;
  String?product_description;
  double?order_qty;
  String?project_name;

  Data({
    this.dn_no,
    this.dn_date,
    this.product_code,
    this.product_description,
    this.order_qty,
    this.project_name,
  });

  Data.fromJson(Map<String, dynamic> json) {
    dn_no = json['PR_DLYN_PHY_DNNO'];
    dn_date = json['PR_DLYN_DN_DATE'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    order_qty = json['PR_DLYN_APPROVED_QTY'];
    project_name = json['SALES_PM_PROJECT_NAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PR_DLYN_PHY_DNNO'] = this.dn_no;
    data['PR_DLYN_DN_DATE'] = this.dn_date;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['PR_DLYN_APPROVED_QTY'] = this.order_qty;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    return data;
  }
}