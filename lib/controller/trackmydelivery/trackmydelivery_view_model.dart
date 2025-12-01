import 'dart:convert';

import 'package:oxive/models/trackmydelivery/trackmydelivery_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:oxive/models/trackmydelivery/trackmydeliverymap_model.dart';
import 'package:intl/intl.dart';


class TrackmydeliveryViewModel extends GetxController {
  final _api = LoginRepository();
  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;
  RxString errormap = ''.obs;
  final trackmydelivery = TrackmydeliveryModel().obs;
  final trackmydeliverymap = TrackmydeliverymapModel().obs;

  RxBool loading = false.obs;
  RxBool loadingmap = false.obs;

  Future<void> gettrackmydelivery() async {
    loading.value = true;
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    Map data = {
      'Username': username,
      'FromDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
      'ToDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
      'CustomerCode': customercode,
      'ProjectCode': 'NOTAPPLICABLE',
    };

   // 'FromDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
   // 'ToDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),

    try {
      final value = await _api.trackmydeliveryApi(data);
      settrackmydelivery(value);
      loading.value = false;
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }
  }

  Future<void> gettrackmydeliverymap() async {
    loadingmap.value = true;
    try {


  //    loading.value = true;
      SharedPreferences sp = await SharedPreferences.getInstance();

      var username = sp.getString('username');
      var customercode = sp.getString('user_id');

      Map data = {
        'Username': username,
        'FromDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
        'ToDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
        'CustomerCode': customercode,
        'ProjectCode': 'NOTAPPLICABLE',
      };

    //  'FromDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),
    //  'ToDate': DateFormat("dd-MMM-yyyy").format(DateTime.now()),

     final value = await _api.trackmydeliveryApi(data);

      var model = TrackmydeliveryMapViewModel(
        gpsTruckFilterModel: [
      for (int i = 0; i < value.data!.length; i++)
        GpsTruckFilterModel(TruckPlateNoOrAssetID: value.data![i].car_track_id, ProjectName: value.data![i].project_name,CustomerName: value.data![i].customer_name,DriverName : value.data![i].truck_driver,ThisLoadQuantity : value.data![i].deliver_qty),
        ],
      );


      Map<String, String> data_new = {
        'gpsTruckFilterModel': jsonEncode(model.toJson()), // Now works!
      };



      final value_new = await _api.trackmydeliverymapApi(jsonEncode(model.toJson()));




      settrackmydeliverymap(value_new);
      loadingmap.value = false;
    } catch (error) {
      setErrorMap(errormap.toString());
      loadingmap.value = false;
    }
  }

  void setError(String _value) => error.value = _value;
  void setErrorMap(String _valuemap) => errormap.value = _valuemap;
  void settrackmydelivery(TrackmydeliveryModel _value) => trackmydelivery.value = _value;
  void settrackmydeliverymap(TrackmydeliverymapModel _valuemap) => trackmydeliverymap.value = _valuemap;

}