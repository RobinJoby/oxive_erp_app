class AppvrReqModel {
  String? message;
  List<Data>? data;

  AppvrReqModel(
      {
        this.message,
        this.data,
      });

  AppvrReqModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['AD_MAIL_APPROVAL_FORMS'] != null) {
      data = <Data>[];
      json['AD_MAIL_APPROVAL_FORMS'].forEach((v) {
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

  String?item_id;
  String?item_name;
  String?id;
  String?description;


  Data({
    this.item_id,
    this.item_name,
    this.id,
    this.description,

  });

  Data.fromJson(Map<String, dynamic> json) {
    item_id = json['AD_MI_ITEMID'];
    item_name = json['AD_MI_ITEMNAME'];
    id = json['AD_AF_ID'];
    description = json['AD_AF_DESCRIPTION'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AD_MI_ITEMID'] = this.item_id;
    data['AD_MI_ITEMNAME'] = this.item_name;
    data['AD_AF_ID'] = this.id;
    data['AD_AF_DESCRIPTION'] = this.description;

    return data;
  }
}