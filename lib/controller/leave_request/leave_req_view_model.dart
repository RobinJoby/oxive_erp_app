import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:oxive/models/leave_balance/leavebalance_model.dart';
import 'package:oxive/models/leaverequest/leave_req_model.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/response/status.dart';
import '../../models/dashboard/dashboard_model.dart';
import '../../res/routes/routes_name.dart';

class LeaveReqViewModel extends GetxController {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  final emailInputController = TextEditingController().obs;
  final passwordInputController = TextEditingController().obs;
  final enteryourRemarkController = TextEditingController().obs;
  final fromDateController = TextEditingController().obs;
  final toDateController = TextEditingController().obs;

  RxBool loading = false.obs;

  void leavereqApi(context) async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    DateTime start_date = DateTime.now();
    String formattedstartDate = DateFormat('dd-MMM-yyyy').format(start_date);
    DateTime end_date = DateTime.now();
    String formattedendDate = DateFormat('dd-MMM-yyyy').format(end_date);

    Map data = {
      'UserId' : username,
      'LeaveType' : '901',
      'ReqStartDate' : fromDateController.value.text,
      'ReqEndDate' : toDateController.value.text,
      'EntryRemarks' : enteryourRemarkController.value.text,
    };
    _api.leavereqApi(data).then((value) async {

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
            msg: 'Leave Request Successfully Submitted',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        getleaverequest('PENDING');

        Navigator.of(context).pop();
     //   Get.toNamed(RouteName.myLeaveRequestTabContainerScreen);

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  Future<void> getleaverequest(type) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var status = type;
    DateTime today = DateTime.now();
    DateTime desiredDate = DateTime(
      today.year,
      today.month,
      today.day-20,
    );
    String formatdesiredDate = DateFormat('dd-MMM-yyyy').format(desiredDate);
    DateTime end_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(end_date);


    Map data = {
      'UserId' : username,
      'Status' : status,
      'LeaveType' : '901',
      'fromDate' : formatdesiredDate,
      'todate' : formattedDate,
      'FilteType' : 'STARTDATE',
    };
    _api.leaverequestApi(data).then((value) async {

      setleaverequest(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getleavebalance() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var emp_code = sp.getString('emp_code');
    DateTime end_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(end_date);

    Map data = {
      'UserId' : username,
      'ReqStartDate': "31-Dec-2024",
      'EmpCode' : emp_code,
    };
    _api.leavebalanceApi(data).then((value) async {

      setleavebalance(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }


  final rxRequestStatus = Status.LOADING.obs ;
  final leaverequest = LeaveReqModel().obs ;
  final leavebalance = LeavebalanceModel().obs;
  RxString error = ''.obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value ;
  void setleaverequest(LeaveReqModel _value) => leaverequest.value = _value ;
  void setError(String _value) => error.value = _value ;
  void setleavebalance(LeavebalanceModel _value) => leavebalance.value = _value;


}