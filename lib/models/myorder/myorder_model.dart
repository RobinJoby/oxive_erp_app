class MyorderModel {
  String? message;
  List<Data>? data;

  MyorderModel(
      {this.message,
        this.data,
      });

  MyorderModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PR_MOB_CUST_ORDER_REQUEST_DB'] != null) {
      data = <Data>[];
      json['PR_MOB_CUST_ORDER_REQUEST_DB'].forEach((v) {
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
  String?project_name;
  String?customer_code;
  double?order_qty;
  String?status;
  String?reconfirm_remark;
  String?reconfirm_date;

  Data({
    this.order_no,
    this.order_date,
    this.project_name,
    this.customer_code,
    this.order_qty,
    this.status,
    this.reconfirm_remark,
    this.reconfirm_date
  });

  Data.fromJson(Map<String, dynamic> json) {
    order_no = json['PROD_MOB_COR_ORDER_NO'];
    order_date = json['PROD_MOB_COR_ORDER_DATE'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    customer_code = json['SALES_CUS_CUSTOMER_CODE'];
    order_qty = json['PROD_MOB_COR_QTY_ORDERED'];
    status = json['ORDERREQUESTSTATUS'];
    reconfirm_remark = json['PROD_MOB_COR_RECONFIRM_REASON'];
    reconfirm_date = json['PROD_MOB_COR_RECONFIRM_DT_TIME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PROD_MOB_COR_ORDER_NO'] = this.order_no;
    data['PROD_MOB_COR_ORDER_DATE'] = this.order_date;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['SALES_CUS_CUSTOMER_CODE'] = this.customer_code;
    data['PROD_MOB_COR_QTY_ORDERED'] = this.order_qty;
    data['ORDERREQUESTSTATUS'] = this.status;
    data['PROD_MOB_COR_RECONFIRM_REASON'] = this.reconfirm_remark;
    data['PROD_MOB_COR_RECONFIRM_DT_TIME'] = this.reconfirm_date;
   return data;
  }
}