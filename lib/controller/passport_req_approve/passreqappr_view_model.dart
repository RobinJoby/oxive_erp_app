import 'package:fluttertoast/fluttertoast.dart';
import 'package:oxive/models/levreqappr_model/levreqappr_model.dart';
import 'package:oxive/models/passportreqappr_model/passportreqappr_model.dart';
import 'package:oxive/res/routes/routes_name.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';




class PassreqapprViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;

  RxBool loading = false.obs;

  final passreqappr = PassportreqapprModel().obs;

  final apprvStartdateController = TextEditingController().obs;
  final apprvEnddateController = TextEditingController().obs;
  final enteryourRemarkController = TextEditingController().obs;


  Future<void> getpassreqappr(context,loading_status) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');

    Map data = {
      'UserId' : username,
    };
    _api.passreqapprApi(data).then((value) async {
      print("sdfsdf");
      print(value);

      setpassreqappr(value);
      if(loading_status){
        Navigator.of(context).pop();
      }

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  void passportreqapprApi(context,req_id) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    DateTime start_date = DateTime.now();
    String formattedstartDate = DateFormat('dd-MMM-yyyy').format(start_date);
    DateTime end_date = DateTime.now();
    String formattedendDate = DateFormat('dd-MMM-yyyy').format(end_date);
    print(req_id);

    Map data = {
      'UserId' : username,
      'Status' : 'VERIFIED',
      'REQno' : req_id,
      'RejectedRemarks' : enteryourRemarkController.value.text,
      'ReqStartDate' : apprvStartdateController.value.text,
      'ReqEndDate' : apprvEnddateController.value.text,
    };
    print('passport approve');
    print(data);
    _api.passportreqapprApi(data).then((value) async {

      loading.value = false ;

      if(value['Status'] != true){
        Fluttertoast.showToast(
            msg:  value['Message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );

      }else {

        Fluttertoast.showToast(
            msg: 'Passport Request Approved',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        enteryourRemarkController.value.text = '';

        getpassreqappr(context,true);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  void passportreqrejectApi(context,req_id) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    DateTime start_date = DateTime.now();
    String formattedstartDate = DateFormat('dd-MMM-yyyy').format(start_date);
    DateTime end_date = DateTime.now();
    String formattedendDate = DateFormat('dd-MMM-yyyy').format(end_date);
    print(req_id);

    Map data = {
      'UserId' : username,
      'REQno' : req_id,
      'Status' : 'REJECTED',
      'ReqStartDate' : apprvStartdateController.value.text,
      'ReqEndDate' : apprvEnddateController.value.text,
      'RejectedRemarks' : enteryourRemarkController.value.text,
    };
    _api.passportreqrejectApi(data).then((value) async {

      loading.value = false ;

      if(value['Status'] != true){
        Fluttertoast.showToast(
            msg:  value['Message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );

      }else {

        Fluttertoast.showToast(
            msg: 'Passport Request Rejected',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        // Get.toNamed(RouteName.mypassportreqtabContainerScreen);
        getpassreqappr(context,true);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }


  void setError(String _value) => error.value = _value;
  void setpassreqappr(PassportreqapprModel _value) => passreqappr.value = _value ;

}