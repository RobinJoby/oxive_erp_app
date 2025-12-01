
class OrderdetailsModel {

  String? message;
  List<Data>? data;

  OrderdetailsModel(
      {this.message,
        this.data,
      });

  OrderdetailsModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PR_MOB_ORDER_DATA'] != null) {
      data = <Data>[];
      json['PR_MOB_ORDER_DATA'].forEach((v) {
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
  String?order_no;
  String?order_date;
  String?enq_no;
  String?cus_code;
  String?cus_name;
  String?project_code;
  String?project_name;
  String?location_code;
  String?location_name;
  String?station_code;
  String?station_name;
  String?product_code;
  String?product_des;
  String?product_remarks;
  double?order_qty;
  double?no_of_cubes;
  String?tech_req;
  String?dry_mix;
  String?ice_add;
  String?temp_code;
  String?temp_des;
  String?supply_date;
  String?supply_date_to;
  String?supply_time;
  int?interval_time;
  double?per_hr_qty;
  String?struct_code;
  String?struct_des;
  String?flr_code;
  String?flr_name;
  String?muncipality;
  String?pump_add;
  String?pump_code;
  String?pump_des;
  double?pump_length;
  String?pump_req;
  String?extra_pipe_req;
  String?placing_boom_req;
  double?qty_per_mix;
  String?rta_permssn;
  String?odr_remarks;
  String?status;

  Data({
    this.order_no,
    this.order_date,
    this.enq_no,
    this.cus_code,
    this.cus_name,
    this.project_code,
    this.project_name,
    this.location_code,
    this.location_name,
    this.station_code,
    this.station_name,
    this.product_code,
    this.product_des,
    this.product_remarks,
    this.order_qty,
    this.no_of_cubes,
    this.tech_req,
    this.dry_mix,
    this.ice_add,
    this.temp_code,
    this.temp_des,
    this.supply_date,
    this.supply_date_to,
    this.supply_time,
    this.interval_time,
    this.per_hr_qty,
    this.struct_code,
    this.struct_des,
    this.flr_code,
    this.flr_name,
    this.muncipality,
    this.pump_add,
    this.pump_code,
    this.pump_des,
    this.pump_length,
    this.pump_req,
    this.extra_pipe_req,
    this.placing_boom_req,
    this.qty_per_mix,
    this.rta_permssn,
    this.odr_remarks,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    order_no = json['PROD_MOB_COR_ORDER_NO'];
    order_date = json['PROD_MOB_COR_ORDER_DATE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    order_qty = json['PROD_MOB_COR_QTY_ORDERED'];
    status = json['ORDERREQUESTSTATUS'];
    enq_no = json['SALES_INQM_ENQUIRY_NO'];
    cus_code = json['SALES_CUS_CUSTOMER_CODE'];
    cus_name = json['SALES_CUS_CUSTOMER_NAME'];
    project_code = json['SALES_PM_PROJECT_CODE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    location_code = json['SALES_LM_LOCATION_CODE'];
    location_name = json['SALES_LM_LOCATION_NAME'];
    station_code = json['SALES_STN_STATION_CODE'];
    station_name = json['SALES_STN_STATION_NAME'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    product_des = json['TECH_PM_PRODUCT_DESCRIPTION'];
    product_remarks = json['TECH_PM_PRODUCT_REMARKS'];
    no_of_cubes = json['PROD_MOB_NOOFCUBES'];
    tech_req = json['PROD_MOB_TECHNICANREQUIRED'];
    dry_mix = json['PROD_MOB_COR_DRYMIX_YN'];
    ice_add = json['PROD_MOB_COR_ICE_ADDED'];
    temp_code = json['TECH_MOB_PM_PRODUCT_CODE_ICE'];
    temp_des = json['PRODUCT_DESCRIPTION_ICE'];
    supply_date = json['PROD_MOB_COR_SUPPLY_DATE'];
    supply_date_to = json['PROD_MOB_COR_SUPPLY_DATE_TO'];
    supply_time = json['PROD_MOB_COR_SUPPLY_TIME'];
    interval_time = json['PROD_MOB_COR_INTERVAL_TIME'];
    per_hr_qty = json['PROD_MOB_COR_PERHOURQTY'];
    struct_code = json['TECH_ST_STRUCT_CODE'];
    struct_des = json['TECH_ST_STRUCT_DESCRIPTION'];
    flr_code = json['PC_FLR_CODE'];
    flr_name = json['PC_FLR_NAME'];
    muncipality = json['PROD_MOB_MUNICIPALITYAPPYN'];
    pump_add = json['PROD_MOB_COR_PUMP_ADDED'];
    pump_code = json['TECH_MOB_PM_PRODUCT_CODE_PUMP'];
    pump_des = json['PRODUCT_DESCRIPTION_PUMP'];
    pump_length = json['PROD_MOB_COR_PUMPBOOMLENGTH'];
    pump_req = json['PROD_MOB_COR_TWOPUMPSREQUIRED'];
    extra_pipe_req = json['PROD_MOB_COR_EXTRAPIPEREQUIRED'];
    placing_boom_req = json['PROD_MOB_COR_PLACINGBOOMREQRD'];
    qty_per_mix = json['PROD_MOB_COR_MAXQTYPERMIXER'];
    rta_permssn = json['PROD_MOB_COR_RTAPERMISSIONYN'];
    odr_remarks = json['PROD_MOB_COR_REMARKS'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PROD_MOB_COR_ORDER_NO'] = this.order_no;
    data['PROD_MOB_COR_ORDER_DATE'] = this.order_date;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['PROD_MOB_COR_QTY_ORDERED'] = this.order_qty;
    data['ORDERREQUESTSTATUS'] = this.status;
    data['SALES_INQM_ENQUIRY_NO'] = this.enq_no;
    data['SALES_CUS_CUSTOMER_CODE'] = this.cus_code;
    data['SALES_CUS_CUSTOMER_NAME'] = this.cus_name;
    data['SALES_PM_PROJECT_CODE'] = this.project_code;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['SALES_LM_LOCATION_CODE']= this.location_code;
    data['SALES_LM_LOCATION_NAME']= this.location_name;
    data['SALES_STN_STATION_CODE']= this.station_code;
    data['SALES_STN_STATION_NAME']= this.station_name;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['TECH_PM_PRODUCT_DESCRIPTION']=this.product_des;
    data['TECH_PM_PRODUCT_REMARKS']=this.product_remarks;
    data['PROD_MOB_NOOFCUBES']=this.no_of_cubes;
    data['PROD_MOB_TECHNICANREQUIRED']=this.tech_req;
    data['PROD_MOB_COR_DRYMIX_YN']=this.dry_mix;
    data['PROD_MOB_COR_ICE_ADDED']=this.ice_add;
    data['TECH_MOB_PM_PRODUCT_CODE_ICE']=this.temp_code;
    data['PRODUCT_DESCRIPTION_ICE']=this.temp_des;
    data['PROD_MOB_COR_SUPPLY_DATE']=this.supply_date;
    data['PROD_MOB_COR_SUPPLY_DATE_TO']=this.supply_date_to;
    data['PROD_MOB_COR_SUPPLY_TIME']=this.supply_time;
    data['PROD_MOB_COR_INTERVAL_TIME']=this.interval_time;
    data['PROD_MOB_COR_PERHOURQTY']=this.per_hr_qty;
    data['TECH_ST_STRUCT_CODE']=this.struct_code;
    data['TECH_ST_STRUCT_DESCRIPTION']=this.struct_des;
    data['PC_FLR_CODE']=this.flr_code;
    data['PC_FLR_NAME']=this.flr_name;
    data['PROD_MOB_MUNICIPALITYAPPYN']=this.muncipality;
    data['PROD_MOB_COR_PUMP_ADDED']=this.pump_add;
    data['TECH_MOB_PM_PRODUCT_CODE_PUMP']=this.pump_code;
    data['PRODUCT_DESCRIPTION_PUMP']=this.pump_des;
    data['PROD_MOB_COR_PUMPBOOMLENGTH']=this.pump_length;
    data['PROD_MOB_COR_TWOPUMPSREQUIRED']=this.pump_req;
    data['PROD_MOB_COR_EXTRAPIPEREQUIRED']=this.extra_pipe_req;
    data['PROD_MOB_COR_PLACINGBOOMREQRD']=this.placing_boom_req;
    data['PROD_MOB_COR_MAXQTYPERMIXER']=this.qty_per_mix;
    data['PROD_MOB_COR_RTAPERMISSIONYN']=this.rta_permssn;
    data['PROD_MOB_COR_REMARKS']=this.odr_remarks;
    return data;
  }
}