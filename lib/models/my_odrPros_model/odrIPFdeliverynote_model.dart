class OdripfdeliverynoteModel {
  String? message;
  List<Data>? data;

  OdripfdeliverynoteModel(
      {this.message,
        this.data,
      });

  OdripfdeliverynoteModel.fromJson(Map<String, dynamic> json) {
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
  double?approve_qty;


  Data({
    this.dn_no,
    this.dn_date,
    this.product_code,
    this.product_description,
    this.approve_qty,
  });

  Data.fromJson(Map<String, dynamic> json) {
    dn_no = json['PR_DLYN_PHY_DNNO'];
    dn_date = json['PR_DLYN_DN_DATE'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    approve_qty = json['PR_DLYN_APPROVED_QTY'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PR_DLYN_PHY_DNNO'] = this.dn_no;
    data['PR_DLYN_DN_DATE'] = this.dn_date;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['PR_DLYN_APPROVED_QTY'] = this.approve_qty;
    return data;
  }

}