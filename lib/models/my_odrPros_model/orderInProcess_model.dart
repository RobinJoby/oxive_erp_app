class OrderinprocessModel {
  String? message;
  List<Data>? data;

  OrderinprocessModel(
      {this.message,
        this.data,
      });

  OrderinprocessModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['PR_CUSTOMER_ORDER'] != null) {
      data = <Data>[];
      json['PR_CUSTOMER_ORDER'].forEach((v) {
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

  String?order_id;
  String?project_name;
  String?ordered_date;
  String?product_code;
  String?cus_name;
  String?product_description;
  double?order_qty;
  double?supply_qty;
  double?balance_qty;

  Data({
    this.order_id,
    this.project_name,
    this.ordered_date,
    this.product_code,
    this.cus_name,
    this.product_description,
    this.order_qty,
    this.supply_qty,
    this.balance_qty
  });

  Data.fromJson(Map<String, dynamic> json) {
    order_id = json['PROD_CUSTORD_ORDER_NO'];
    project_name = json['SALES_PM_PROJECT_NAME'];
    ordered_date = json['PROD_CUSTORD_ORDER_DATE'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    cus_name = json['SALES_CUS_CUSTOMER_NAME'];
    product_description = json['TECH_PM_PRODUCT_DESCRIPTION'];
    order_qty = json['PROD_CUSTORD_QTY_ORDERED'];
    supply_qty = json['PROD_CUSTORD_QTY_SUPPLIED'];
    balance_qty = json['BALANCE_QTY'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PROD_CUSTORD_ORDER_NO'] = this.order_id;
    data['SALES_PM_PROJECT_NAME'] = this.project_name;
    data['PROD_CUSTORD_ORDER_DATE'] = this.ordered_date;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['SALES_CUS_CUSTOMER_NAME'] = this.cus_name;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_description;
    data['PROD_CUSTORD_QTY_ORDERED'] = this.order_qty;
    data['PROD_CUSTORD_QTY_SUPPLIED'] = this.supply_qty;
    data['BALANCE_QTY'] = this.balance_qty;
    return data;
  }
}