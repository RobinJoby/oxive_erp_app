class TrackmydeliveryModel {
  String? message;
  List<Data>? data;

  TrackmydeliveryModel(
      {this.message,
        this.data,
      });

  TrackmydeliveryModel.fromJson(Map<String, dynamic> json) {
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
  String?truck_no;
  String?dn_date;
  String?project_name;
  String?product_code;
  String?product_description;
  String?station_name;
  double?deliver_qty;
  String?truck_name;
  String?truck_driver;
  String?driver_code;
  String?plate_number;
  String?customer_name;
  String?car_track_id;

  Data({
    this.dn_no,
    this.truck_no,
    this.dn_date,
    this.project_name,
    this.product_code,
    this.product_description,
    this.station_name,
    this.deliver_qty,
    this.truck_name,
    this.truck_driver,
    this.driver_code,
    this.plate_number,
    this.customer_name,
    this.car_track_id
  });

  Data.fromJson(Map<String, dynamic> json) {
    dn_no = json['PR_DLYN_DN_NO'];
    truck_no = json['PR_DLYN_TRUCK_NO'];
    dn_date = json['PR_DLYN_DN_DATE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    station_name = json['SALES_STN_STATION_NAME'];
    deliver_qty = json['PR_DLYN_APPROVED_QTY'];
    truck_name = json['TECH_PLM_PLANT_NAME'];
    truck_driver = json['TRUCKDRIVER'];
    driver_code = json['TECH_PLM_PLANT_CODE'];
    plate_number = json['FA_FAM_PLATENO'];
    customer_name = json['SALES_CUS_CUSTOMER_NAME'];
    car_track_id = json['CAR_TRACK_ID'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PR_DLYN_DN_NO'] = this.dn_no;
    data['PR_DLYN_TRUCK_NO'] = this.truck_no;
    data['PR_DLYN_DN_DATE'] = this.dn_date;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['SALES_STN_STATION_NAME'] = this.station_name;
    data['PR_DLYN_APPROVED_QTY'] = this.deliver_qty;
    data['TECH_PLM_PLANT_NAME'] = this.truck_name;
    data['TRUCKDRIVER'] = this.truck_driver;
    data['TECH_PLM_PLANT_CODE'] = this.driver_code;
    data['FA_FAM_PLATENO'] = this.plate_number;
    data['SALES_CUS_CUSTOMER_NAME'] = this.customer_name;
    data['CAR_TRACK_ID'] = this.car_track_id;

    return data;
  }
}

class TrackmydeliveryMapViewModel {

  List<GpsTruckFilterModel> gpsTruckFilterModel;

  TrackmydeliveryMapViewModel({required this.gpsTruckFilterModel});

  // Convert object to JSON map
  Map<String, dynamic> toJson() {
    return {
      'gpsTruckFilterModel': gpsTruckFilterModel.map((e) => e.toJson()).toList(),
    };
  }
}

// Example sub-model
class GpsTruckFilterModel {
  String? TruckPlateNoOrAssetID;
  String? ProjectName;
  String? CustomerName;
  String? DriverName;
  double? ThisLoadQuantity;

  GpsTruckFilterModel({required this.TruckPlateNoOrAssetID, required this.ProjectName,required this.CustomerName,required this.DriverName,required this.ThisLoadQuantity});

  Map<String, dynamic> toJson() {
    return {
      'TruckPlateNoOrAssetID': TruckPlateNoOrAssetID,
      'ProjectName': ProjectName,
      'CustomerName': CustomerName,
      'DriverName': DriverName,
      'ThisLoadQuantity': ThisLoadQuantity,
    };
  }
}


