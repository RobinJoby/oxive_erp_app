import 'package:oxive/models/barcode_scanner/assetdata_model.dart';
import 'package:oxive/models/barcode_scanner/barcode_data_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';

class BarcodeScannerViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;
  final barcodedata = BarcodeDataModel().obs;
  final assetdata = AssetdataModel().obs;



  Future<void> getbarcodedata(String barcode) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');


    Map data = {
      'UserId' : username,
      'BarCode' : barcode,
    };
    _api.barcodedataApi(data).then((value) async {

      setbarcodedata(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getassetdata(String barcode) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');


    Map data = {
      'UserId' : username,
      'BarCode' : barcode,
    };
    _api.assetdataApi(data).then((value) async {

      setassetdata(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  void setError(String _value) => error.value = _value;

  void setbarcodedata(BarcodeDataModel _value) => barcodedata.value = _value ;
  void setassetdata(AssetdataModel _value) => assetdata.value = _value ;

}