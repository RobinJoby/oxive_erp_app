import 'package:oxive/models/cscTestResult/csctestresult_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CsctestresultViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;
  final cscTestResult = CsctestresultModel().obs;



  Future<void> getcscTestResult() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    DateTime now_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now_date);


    Map data = {
      'Username' : username,
      'FromDate' : '01-Sep-2024',
      'ToDate' : formattedDate,
      'CustomerCode' : customercode,
    };
    _api.cscTestResultApi(data).then((value) async {

      setcscTestResult(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }
  void setError(String _value) => error.value = _value;

  void setcscTestResult(CsctestresultModel _value) => cscTestResult.value = _value ;

}