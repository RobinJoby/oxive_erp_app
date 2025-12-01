import 'package:oxive/models/my_odrPros_model/odrIPFdeliverynote_model.dart';
import 'package:oxive/models/my_odrPros_model/orderInProcess_model.dart';
import 'package:oxive/models/project/project_model.dart';
import 'package:oxive/models/project/projectproduct_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';



class OrderinprocessViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;
  final projectNameController = TextEditingController().obs;
  final projectCodeController = TextEditingController().obs;
  final fromDateController = TextEditingController().obs;
  final toDateController = TextEditingController().obs;

  final orderInProcess= OrderinprocessModel().obs;
  final deliverynote = OdripfdeliverynoteModel().obs;
  final projectdata =ProjectModel().obs ;
  final projectmoredata= ProjectproductModel().obs ;
  RxBool loading = false.obs;





  Future<void> getorderInProcess() async {
    loading.value = true;

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    Map data = {
      'Username' : username,
      'CustomerCode' : customercode,
      'ProjectCode' : 'NOTAPPLICABLE',
    };
    try {
      final value = await _api.orderInProcessApi(data);
      setorderInProcess(value);
      loading.value = false;
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }

  }

  Future<void> getdeliverynote(order_id) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    DateTime today = DateTime.now();
    DateTime desiredDate = DateTime(
      today.year,
      today.month,
      today.day-25,
    );
    String formatdesiredDate = DateFormat('dd-MMM-yyyy').format(desiredDate);
    DateTime now_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now_date);

    print(order_id);
    Map data = {
      'Username' : username,
      'FromDate' : formatdesiredDate,
      'ToDate' : formattedDate,
      'CustomerCode' : customercode,
      'OrderNumber' : order_id,
    };
    _api.deliverynoteApi(data).then((value) async {

      setdeliverynote(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getfiltermyorderinprocess() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    Map data = {
      'Username' : username,
      'CustomerCode' : customercode,
      'ProjectCode' : projectCodeController.value.text, // 'NOTAPPLICABLE'
      'FromDate' : fromDateController.value.text,
      'ToDate' : toDateController.value.text,
    };

    print(data);

    _api.filtermyorderinprocessApi(data).then((value) async {

      setfiltermyorderinprocess(value);
      fromDateController.value.text = '';
      toDateController.value.text = '';
      projectCodeController.value.text = '';

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getprojectdata() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    Map data = {
      'Username' : username,
      'CustomerCode' : customercode,
    };
    _api.projectApi(data).then((value) async {

      setprojectdata(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getprojectmoredata(project_code) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    var splitdata = project_code.split('-');
    var projectnew_code = splitdata[0];
    var projectnew_enq_no = splitdata[1];

    Map data = {
      'Username' : username,
      'CustomerCode' : customercode,
      'ProjectCode' : projectnew_code,
      'ContractNo' : projectnew_enq_no,
    };
    _api.projectmoredataApi(data).then((value) async {
      setprojectmoredata(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  void setError(String _value) => error.value = _value;
  void setprojectdata(ProjectModel _value) {
    projectdata.value = _value ;
  }
  void setprojectmoredata(ProjectproductModel _value) {
    projectmoredata.value = _value;
  }
  void setorderInProcess(OrderinprocessModel _value) => orderInProcess.value = _value ;
  void setdeliverynote(OdripfdeliverynoteModel _value) => deliverynote.value = _value;
  void setfiltermyorderinprocess(OrderinprocessModel _value) => orderInProcess.value = _value ;

}