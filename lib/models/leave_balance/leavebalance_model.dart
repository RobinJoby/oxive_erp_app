
class LeavebalanceModel {
  String? message;
  List<Data>? data;

  LeavebalanceModel(
      {this.message,
        this.data,
      });

  LeavebalanceModel.fromJson(Map<String, dynamic> json) {
    message = json['Message'];
    if (json['LEAVE_BALANCE'] != null) {
      data = <Data>[];
      json['LEAVE_BALANCE'].forEach((v) {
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

  String?lev_blnce;

  Data({
    this.lev_blnce,
  });

  Data.fromJson(Map<String, dynamic> json) {
    lev_blnce = json['LEAVE_BALANCE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LEAVE_BALANCE'] = this.lev_blnce;
    return data;
  }
  @override
  String toString() {
    return lev_blnce!;
  }
}