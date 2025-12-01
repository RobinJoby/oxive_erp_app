class AppvreqvaluesModel {
  String? message;
  List<Data>? data;

  AppvreqvaluesModel(
      {
        this.message,
        this.data,
      });

  AppvreqvaluesModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['APPROVAL_ACTION'] != null) {
      data = <Data>[];
      json['APPROVAL_ACTION'].forEach((v) {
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

  String?approval_req;
  String?item_id;
  String?id;
  String?label1;
  String?value1;
  String?label2;
  String?value2;
  String?label3;
  String?value3;
  String?label4;
  String?value4;
  String?label5;
  String?value5;
  String?label6;
  String?value6;
  String?label7;
  String?value7;
  String?label8;
  String?value8;
  String?label9;
  String?value9;
  double?finyearid;

  Data({
    this.approval_req,
    this.item_id,
    this.id,
    this.label1,
    this.value1,
    this.label2,
    this.value2,
    this.label3,
    this.value3,
    this.label4,
    this.value4,
    this.label5,
    this.value5,
    this.label6,
    this.value6,
    this.label7,
    this.value7,
    this.label8,
    this.value8,
    this.label9,
    this.value9,
    this.finyearid

  });

  Data.fromJson(Map<String, dynamic> json) {
    approval_req = json['APPROVAL_REQUIRED'];
    item_id = json['AD_MI_ITEMID'];
    id = json['AD_AF_ID'];
    finyearid = json['FINYEARID'];
    label1 = json['LABEL1'];
    value1 = json['VALUE1'];
    label2 = json['LABEL2'];
    value2 = json['VALUE2'];
    label3 = json['LABEL3'];
    value3 = json['VALUE3'];
    label4 = json['LABEL4'];
    value4 = json['VALUE4'];
    label5 = json['LABEL5'];
    value5 = json['VALUE5'];
    label6 = json['LABEL6'];
    value6 = json['VALUE6'];
    label7 = json['LABEL7'];
    value7 = json['VALUE7'];
    label8 = json['LABEL8'];
    value8 = json['VALUE8'];
    label9 = json['LABEL9'];
    value9 = json['VALUE9'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['APPROVAL_REQUIRED'] = this.approval_req;
    data['AD_MI_ITEMID'] = this.item_id;
    data['AD_AF_ID'] = this.id;
    data['FINYEARID'] = this.finyearid;
    data['LABEL1'] = this.label1;
    data['VALUE1'] = this.value1;
    data['LABEL2'] = this.label2;
    data['VALUE2'] = this.value2;
    data['LABEL3'] = this.label3;
    data['VALUE3'] = this.value3;
    data['LABEL4'] = this.label4;
    data['VALUE4'] = this.value4;
    data['LABEL5'] = this.label5;
    data['VALUE5'] = this.value5;
    data['LABEL6'] = this.label6;
    data['VALUE6'] = this.value6;
    data['LABEL7'] = this.label7;
    data['VALUE7'] = this.value7;
    data['LABEL8'] = this.label8;
    data['VALUE8'] = this.value8;
    data['LABEL9'] = this.label9;
    data['VALUE9'] = this.value9;
    return data;
  }
}