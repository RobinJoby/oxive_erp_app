
class TrackmydeliverymapModel {
  String? message;
  List<Data>? data;

  TrackmydeliverymapModel(
      {this.message,
        this.data,
      });

  TrackmydeliverymapModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['GPSCarTrack'] != null) {
      data = <Data>[];
      json['GPSCarTrack'].forEach((v) {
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

  String?out_vehicle_id;
  String?out_registration;
  String?out_driver;
  String?out_latitude;
  String?out_longitude;
  String?out_speed;
  String?out_event_description;
  String?out_event_odo;
  String?out_chassisnr;
  String?ProjectName;
  String?CustomerName;
  String?ThisLoadQuantity;
  String?DateUpdate;
  String?Landmark;




  Data({
    this.out_vehicle_id,
    this.out_registration,
    this.out_driver,
    this.out_latitude,
    this.out_longitude,
    this.out_speed,
    this.out_event_description,
    this.out_event_odo,
    this.out_chassisnr,
    this.ProjectName,
    this.CustomerName,
    this.ThisLoadQuantity,
    this.DateUpdate,
    this.Landmark
  });

  Data.fromJson(Map<String, dynamic> json) {
    out_vehicle_id = json['PlateNumber'] != null ? json['PlateNumber'] : '';
    out_registration = json['VehicleName'] != null ? json['VehicleName'] : '';
    out_driver = json['DriverName']  != null? json['DriverName'] : '';
    out_latitude = json['Latitude'] != null ? json['Latitude'] : '';
    out_longitude = json['Longitude']  != null ? json['Longitude'] : '';
    out_speed = json['Speed']  != null ? json['Speed'] : '';
    out_event_description = json['CarTrackEventDescription'] != null ? json['CarTrackEventDescription'] : '';
    out_event_odo = json['Odometer']  != null ? json['Odometer'] : '';
    out_chassisnr = json['Assetchassisnr']  != null ? json['Assetchassisnr'] : '';
    ProjectName = json['ProjectName']  != null ? json['ProjectName'] : '';
    CustomerName = json['CustomerName']  != null ? json['CustomerName'] : '';
    ThisLoadQuantity = json['ThisLoadQuantity'].toString()  != null ? json['ThisLoadQuantity'].toString() : '';
    DateUpdate = json['DateUpdate']  != null ? json['DateUpdate'] : '';
    Landmark = json['Landmark']  != null ? json['Landmark'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PlateNumber'] = this.out_vehicle_id;
    data['VehicleName'] = this.out_registration;
    data['DriverName'] = this.out_driver;
    data['Latitude'] = this.out_latitude;
    data['Longitude'] = this.out_longitude;
    data['Speed'] = this.out_speed;
    data['CarTrackEventDescription'] = this.out_event_description;
    data['Odometer'] = this.out_event_odo;
    data['Assetchassisnr'] = this.out_chassisnr;
    data['ProjectName'] = this.ProjectName;
    data['CustomerName'] = this.CustomerName;
    data['ThisLoadQuantity'] = this.ThisLoadQuantity;
    data['DateUpdate'] = this.DateUpdate;
    data['Landmark'] = this.Landmark;
    return data;
  }
}