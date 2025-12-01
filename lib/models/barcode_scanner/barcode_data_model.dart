class BarcodeDataModel {
  String? message;
  List<Data>? data;

  BarcodeDataModel(
      {
        this.message,
        this.data,
      });

  BarcodeDataModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['SAFTYITEM_DETAILS'] != null) {
      data = <Data>[];
      json['SAFTYITEM_DETAILS'].forEach((v) {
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

  String?barcode;
  String?item_desc;
  String?branch_name;
  String?station_name;
  String?vendor_name;
  String?brand_name;
  String?asset_desc;
  String?issue_date;
  String?expiry_date;

  Data({
    this.barcode,
    this.item_desc,
    this.branch_name,
    this.station_name,
    this.vendor_name,
    this.brand_name,
    this.asset_desc,
    this.issue_date,
    this.expiry_date
  });

  Data.fromJson(Map<String, dynamic> json) {
    barcode = json['WS_IM_ITEM_TOOL_UQ_CODE'];
    item_desc = json['WS_IM_ITEM_DESC'];
    branch_name = json['AD_BR_NAME'];
    station_name = json['SALES_STN_STATION_NAME'];
    vendor_name = json['RM_VM_VENDOR_NAME'];
    brand_name = json['WS_BM_BRAND_DESC'];
    asset_desc = json['ASSET'];
    issue_date = json['WS_IMT_TOOL_ISSUE_DATE'];
    expiry_date = json['WS_IMT_ITEM_TOOL_EXPIRY_DATE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WS_IM_ITEM_TOOL_UQ_CODE'] = this.barcode;
    data['WS_IM_ITEM_DESC'] = this.item_desc;
    data['AD_BR_NAME'] = this.branch_name;
    data['SALES_STN_STATION_NAME'] = this.station_name;
    data['RM_VM_VENDOR_NAME'] = this.vendor_name;
    data['WS_BM_BRAND_DESC'] = this.brand_name;
    data['ASSET'] = this.asset_desc;
    data['WS_IMT_TOOL_ISSUE_DATE'] = this.issue_date;
    data['WS_IMT_ITEM_TOOL_EXPIRY_DATE'] = this.expiry_date;
    return data;
  }
}