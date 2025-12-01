class AssetdataModel {
  String? message;
  List<Data>? data;

  AssetdataModel(
      {
        this.message,
        this.data,
      });

  AssetdataModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['Asset_DETAILS'] != null) {
      data = <Data>[];
      json['Asset_DETAILS'].forEach((v) {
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

  String?assetcode;
  String?asset_name;
  String?ref_no;
  String?dvn_code;
  String?dvn_name;
  String?station_name;
  String?station_code;

  Data({
    this.asset_name,
    this.assetcode,
    this.ref_no,
    this.station_name,
    this.station_code,
    this.dvn_code,
    this.dvn_name,
  });

  Data.fromJson(Map<String, dynamic> json) {
    assetcode = json['ASSET_CODE'];
    asset_name = json['ASSET_NAME'];
    ref_no = json['ASSET_REF_NO'];
    dvn_name = json['ASSET_DIVISION_NAME'];
    station_name = json['ASSET_STATION_NAME'];
    station_code = json['ASSET_STATION_CODE'];
    dvn_code = json['ASSET_DIVISION_CODE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ASSET_CODE'] = this.assetcode;
    data['ASSET_NAME'] = this.asset_name;
    data['ASSET_REF_NO'] = this.ref_no;
    data['ASSET_DIVISION_NAME'] = this.dvn_name;
    data['ASSET_STATION_NAME'] = this.station_name;
    data['ASSET_STATION_CODE'] = this.station_code;
    data['ASSET_DIVISION_CODE'] = this.dvn_code;
    return data;
  }
}