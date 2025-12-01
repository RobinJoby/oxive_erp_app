
class ProjectproductModel {
  String? message;
  List<CNCR>? cncr;
  List<Pump>? pump;
  List<Temperature>? temperature;
  List<Boomlength>? boomlength;
  List<Location>? location;
  List<Element_type>? element_type;
  List<Floor_master>? floor_master;

  ProjectproductModel(
  {this.message,
    this.cncr,
    this.pump,
    this.temperature,
    this.boomlength,
    this.location,
    this.element_type,
    this.floor_master
  });

  ProjectproductModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['TECH_PRODUCT_MASTER_CNCR'] != null) {
      cncr = <CNCR>[];
      json['TECH_PRODUCT_MASTER_CNCR'].forEach((v) {
        cncr!.add(new CNCR.fromJson(v));
      });
    }

    if (json['TECH_PRODUCT_MASTER_PUMP'] != null) {
      pump = <Pump>[];
      json['TECH_PRODUCT_MASTER_PUMP'].forEach((v) {
        pump!.add(new Pump.fromJson(v));
      });
    }

    if (json['TECH_PRODUCT_MASTER_TEMP'] != null) {
      temperature = <Temperature>[];
      json['TECH_PRODUCT_MASTER_TEMP'].forEach((v) {
        temperature!.add(new Temperature.fromJson(v));
      });
    }

    if (json['BOOMLENGTH'] != null) {
      boomlength = <Boomlength>[];
      json['BOOMLENGTH'].forEach((v) {
        boomlength!.add(new Boomlength.fromJson(v));
      });
    }

    if (json['SL_STATION_MASTER'] != null) {
      location = <Location>[];
      json['SL_STATION_MASTER'].forEach((v) {
        location!.add(new Location.fromJson(v));
      });
    }

    if (json['TECH_ELEMENT_TYPE_MASTER'] != null) {
      element_type = <Element_type>[];
      json['TECH_ELEMENT_TYPE_MASTER'].forEach((v) {
        element_type!.add(new Element_type.fromJson(v));
      });
    }

    if (json['PC_FLOOR_MASTER'] != null) {
      floor_master = <Floor_master>[];
      json['PC_FLOOR_MASTER'].forEach((v) {
        floor_master!.add(new Floor_master.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;

   if (this.cncr != null) {
      data['data'] = this.cncr!.map((v) => v.toJson()).toList();
    }

    if (this.location != null) {
      data['location'] = this.location!.map((v) => v.toJson()).toList();
    }

    if (this.element_type != null) {
      data['element_type'] = this.element_type!.map((v) => v.toJson()).toList();
    }

    if (this.floor_master != null) {
      data['floor_master'] = this.floor_master!.map((v) => v.toJson()).toList();
    }

    if (this.temperature != null) {
      data['temperature'] = this.temperature!.map((v) => v.toJson()).toList();
    }

    if (this.pump != null) {
      data['pump'] = this.pump!.map((v) => v.toJson()).toList();
    }

    if (this.boomlength != null) {
      data['boomlength'] = this.boomlength!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class CNCR {
  String? customer_code;
  String? project_code;
  String? enquiry_num;
  String? product_type;
  String? product_code;
  String? product_des;
  int? slno;

  CNCR({
    this.customer_code,
    this.project_code,
    this.enquiry_num,
    this.product_type,
    this.product_code,
    this.product_des,
    this.slno
  });

  CNCR.fromJson(Map<String, dynamic> json) {
    customer_code = json['SALES_CUS_CUSTOMER_CODE'];
    project_code = json['SALES_PM_PROJECT_CODE'];
    enquiry_num = json['SALES_INQM_ENQUIRY_NO'];
    product_type = json['TECH_PT_PRODUCT_TYPE'];
    product_code = json['TECH_PM_PRODUCT_CODE'];
    product_des = json['TECH_PM_PRODUCT_DESCRIPTION'];
    slno = json['TECH_PT_SLNO'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SALES_CUS_CUSTOMER_CODE'] = this.customer_code;
    data['SALES_PM_PROJECT_CODE'] = this.project_code;
    data['SALES_INQM_ENQUIRY_NO'] = this.enquiry_num;
    data['TECH_PT_PRODUCT_TYPE'] = this.product_type;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_des;
    data['TECH_PT_SLNO'] = this.slno;
    return data;
  }
  @override
  String toString() {
    return product_des!;
  }
}

class Pump {
  String? customer_code;
  String? project_code;
  String? enquiry_num;
  String? product_type;
  String? product_code_pump;
  String? product_des;
  int? slno;

  Pump({
    this.customer_code,
    this.project_code,
    this.enquiry_num,
    this.product_type,
    this.product_code_pump,
    this.product_des,
    this.slno
  });

  Pump.fromJson(Map<String, dynamic> json) {
    customer_code = json['SALES_CUS_CUSTOMER_CODE'];
    project_code = json['SALES_PM_PROJECT_CODE'];
    enquiry_num = json['SALES_INQM_ENQUIRY_NO'];
    product_type = json['TECH_PT_PRODUCT_TYPE'];
    product_code_pump = json['TECH_PM_PRODUCT_CODE'];
    product_des = json['TECH_PM_PRODUCT_DESCRIPTION'];
    slno = json['TECH_PT_SLNO'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SALES_CUS_CUSTOMER_CODE'] = this.customer_code;
    data['SALES_PM_PROJECT_CODE'] = this.project_code;
    data['SALES_INQM_ENQUIRY_NO'] = this.enquiry_num;
    data['TECH_PT_PRODUCT_TYPE'] = this.product_type;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code_pump;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_des;
    data['TECH_PT_SLNO'] = this.slno;
    return data;
  }
  @override
  String toString() {
    return product_des!;
  }
}

class Temperature {
  String? customer_code;
  String? project_code;
  String? enquiry_num;
  String? product_type;
  String? product_code_temp;
  String? product_des;
  int? slno;

  Temperature({
    this.customer_code,
    this.project_code,
    this.enquiry_num,
    this.product_type,
    this.product_code_temp,
    this.product_des,
    this.slno
  });

  Temperature.fromJson(Map<String, dynamic> json) {
    customer_code = json['SALES_CUS_CUSTOMER_CODE'];
    project_code = json['SALES_PM_PROJECT_CODE'];
    enquiry_num = json['SALES_INQM_ENQUIRY_NO'];
    product_type = json['TECH_PT_PRODUCT_TYPE'];
    product_code_temp = json['TECH_PM_PRODUCT_CODE'];
    product_des = json['TECH_PM_PRODUCT_DESCRIPTION'];
    slno = json['TECH_PT_SLNO'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SALES_CUS_CUSTOMER_CODE'] = this.customer_code;
    data['SALES_PM_PROJECT_CODE'] = this.project_code;
    data['SALES_INQM_ENQUIRY_NO'] = this.enquiry_num;
    data['TECH_PT_PRODUCT_TYPE'] = this.product_type;
    data['TECH_PM_PRODUCT_CODE'] = this.product_code_temp;
    data['TECH_PM_PRODUCT_DESCRIPTION'] = this.product_des;
    data['TECH_PT_SLNO'] = this.slno;
    return data;
  }
}

class Boomlength {
  String? boom_length;
  double? sort_id;

  Boomlength({
    this.boom_length,
    this.sort_id
  });

  Boomlength.fromJson(Map<String, dynamic> json) {
    boom_length = json['BOOM_LENGTH'];
    sort_id = json['SORT_ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['BOOM_LENGTH'] = this.boom_length;
    data['SORT_ID'] = this.sort_id;
    return data;
  }
  @override
  String toString() {
    return boom_length!;
  }
}

class Location {
  String? name;
  String? code;

  Location({
    this.name,
    this.code
  });

  Location.fromJson(Map<String, dynamic> json) {
    name = json['SALES_STN_STATION_NAME'];
    code = json['SALES_STN_STATION_CODE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SALES_STN_STATION_NAME'] = this.name;
    data['SALES_STN_STATION_CODE'] = this.code;
    return data;
  }
}

class Element_type {
  String? code;
  String? description;

  Element_type({
    this.description,
    this.code
  });

  Element_type.fromJson(Map<String, dynamic> json) {
    code = json['TECH_ST_STRUCT_CODE'];
    description = json['TECH_ST_STRUCT_DESCRIPTION'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TECH_ST_STRUCT_CODE'] = this.code;
    data['TECH_ST_STRUCT_DESCRIPTION'] = this.description;
    return data;
  }
  @override
  String toString() {
    return description!;
  }
}

class Floor_master {
  String? name;
  String? code;

  Floor_master({
    this.name,
    this.code
  });

  Floor_master.fromJson(Map<String, dynamic> json) {
    name = json['PC_FLR_NAME'];
    code = json['PC_FLR_CODE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PC_FLR_CODE'] = this.code;
    data['PC_FLR_NAME'] = this.name;
    return data;
  }
  @override
  String toString() {
    return name!;
  }
}