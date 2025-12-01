
class UserModel {
  int? user_id;
  String? cus_name;
  String? type ;
  String? emp_code ;
  /* bool? emp_code;
  String? emp_name;
  String? company;
  String? url_string;
  String? host_name;
  String? username;
  int? password;
  String? authorization;
  String? soapaction;
  String? api; */
  UserModel({
    this.user_id,
    this.cus_name,
    this.type,
    this.emp_code
/* this.emp_code,
    this.emp_name,
    this.company,
    this.url_string,
    this.host_name,
    this.username,
    this.password,
    this.authorization,
    this.soapaction,
    this.api  */
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    user_id = json['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_CODE'];
    cus_name = json['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_NAME'];
    type = json['AD_MOB_USER_MASTER']['AD_MOB_UM_USER_TYPE'];
    emp_code = json['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE'];
    /* emp_code = json['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE'];
    emp_name = json['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_NAME'];
    company = json['GPS_FLEET_DEFAULT']['GPS_FLT_COMPANY'];
    url_string = json['GPS_FLEET_DEFAULT']['GLS_FLT_URL_STRING'];
    host_name = json['GPS_FLEET_DEFAULT']['GPS_FLT_HOST_NAME'];
    username = json['GPS_FLEET_DEFAULT']['GPS_FLT_USERNAME'];
    password = json['GPS_FLEET_DEFAULT']['GPS_FLT_PASSWORD'];
    authorization = json['GPS_FLEET_DEFAULT']['GPS_FLT_AUTHORIZATION'];
    soapaction = json['GPS_FLEET_DEFAULT']['GPS_FLT_SOAPACTION'];
    api = json['GPS_FLEET_DEFAULT']['GPS_FLT_XMLNS_API'];  */
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_CODE'] = this.user_id;
    data['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_NAME'] = this.cus_name;
    data['AD_MOB_USER_MASTER']['AD_MOB_UM_USER_TYPE'] = this.type;
    data['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE'] = this.emp_code;
    /* data['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE'] = this.emp_code;
    data['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_NAME'] = this.emp_name;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_COMPANY'] = this.company;
    data['GPS_FLEET_DEFAULT']['GLS_FLT_URL_STRING'] = this.url_string;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_HOST_NAME'] = this.host_name;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_USERNAME'] = this.username;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_PASSWORD'] = this.password;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_AUTHORIZATION'] = this.authorization;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_SOAPACTION'] = this.soapaction;
    data['GPS_FLEET_DEFAULT']['GPS_FLT_XMLNS_API'] = this.api;  */
    return data;
  }
}
