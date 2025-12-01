import 'package:fluttertoast/fluttertoast.dart';
import 'package:oxive/models/levreqappr_model/levreqappr_model.dart';
import 'package:oxive/res/routes/routes_name.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';




class LevreqapprViewModel {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;

  RxBool loading = false.obs;

  final levreqappr = LevreqapprModel().obs;

  final apprvStartdateController = TextEditingController().obs;
  final apprvEnddateController = TextEditingController().obs;
  final enteryourRemarkController = TextEditingController().obs;


  Future<void> getlevreqappr(context, loading_status) async {
    loading.value = true;
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');

    Map data = {
      'UserId': username,
    };

    try {
      final value = await _api.levreqapprApi(data);
      setlevreqappr(value);
      loading.value = false;
      if (loading_status) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }
  }

  void leavereqapprApi(context,req_id) async{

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
      'EntryNo' : req_id,
      'RejectedRemarks' : enteryourRemarkController.value.text,
      'ApprovedStartDate' : apprvStartdateController.value.text,
      'ApprovedEndDate' : apprvEnddateController.value.text,
    };
    _api.leavereqapprApi(data).then((value) async {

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
            msg: 'Leave Request Approved',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        // apprvStartdateController.value.text = '';
        // apprvEnddateController.value.text = '';
        enteryourRemarkController.value.text = '';
        getlevreqappr(context,true);
        // Get.toNamed(RouteName.myLeaveRequestTabContainerScreen);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  void leavereqrejectApi(context,req_id) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    DateTime start_date = DateTime.now();
    String formattedstartDate = DateFormat('dd-MMM-yyyy').format(start_date);
    DateTime end_date = DateTime.now();
    String formattedendDate = DateFormat('dd-MMM-yyyy').format(end_date);
    print(req_id);

    Map data = {
      'UserId' : username,
      'Status' : 'REJECTED',
      'EntryNo' : req_id,
      'RejectedRemarks' : enteryourRemarkController.value.text,
      'ApprovedStartDate' : apprvStartdateController.value.text,
      'ApprovedEndDate' : apprvEnddateController.value.text,
    };
    _api.leavereqrejectApi(data).then((value) async {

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
            msg: 'Leave Request Rejected',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        // Get.toNamed(RouteName.myLeaveRequestTabContainerScreen);
        getlevreqappr(context,true);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  void setError(String _value) => error.value = _value;
  void setlevreqappr(LevreqapprModel _value) => levreqappr.value = _value ;

}