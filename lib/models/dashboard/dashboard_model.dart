class DashboardModel {
  String? message;
  List<Data>? data;

  DashboardModel(
      {this.message,
        this.data,
      });

  DashboardModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['result'][0]['AD_MOB_MODULEITEM'] != null) {
      data = <Data>[];
      json['result'][0]['AD_MOB_MODULEITEM'].forEach((v) {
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
  String? item_id;
  String? item_name;
  String? item_type;
  double? item_slno;
  String? icon_name;
  String? item_menu;
  Data({this.item_id,this.item_name,this.item_type,this.item_slno,this.icon_name,this.item_menu});

  Data.fromJson(Map<String, dynamic> json) {
    item_id = json['AD_MOB_MI_ITEMID'];
    item_name = json['AD_MOB_MI_ITEMNAME'];
    item_type = json['AD_MOB_MI_ITEMTYPE'];
    item_slno = json['AD_MOB_MI_SL_NO'];
    icon_name = json['AD_MI_ICON_NAME'];
    item_menu = json['AD_MI_PRCAST_MOB_MENU_YN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AD_MOB_MI_ITEMID'] = this.item_id;
    data['AD_MOB_MI_ITEMNAME'] = this.item_name;
    data['AD_MOB_MI_ITEMTYPE'] = this.item_type;
    data['AD_MOB_MI_SL_NO'] = this.item_slno;
    data['AD_MI_ICON_NAME'] = this.icon_name;
    data['AD_MI_PRCAST_MOB_MENU_YN'] = this.item_menu;
    return data;
  }
}