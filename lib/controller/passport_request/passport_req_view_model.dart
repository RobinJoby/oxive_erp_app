import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:oxive/models/leave_balance/leavebalance_model.dart';
import 'package:oxive/models/leaverequest/leave_req_model.dart';
import 'package:oxive/models/passport_request/passport_req_model.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:oxive/res/routes/routes_name.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/response/status.dart';

class PassportReqViewModel extends GetxController {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  final emailInputController = TextEditingController().obs;
  final passwordInputController = TextEditingController().obs;
  final enteryourRemarkController = TextEditingController().obs;
  final fromDateController = TextEditingController().obs;
  final toDateController = TextEditingController().obs;

  RxBool loading = false.obs;

  void passportreqApi(leave_type) async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    DateTime start_date = DateTime.now();
    String formattedstartDate = DateFormat('dd-MMM-yyyy').format(start_date);
    DateTime end_date = DateTime.now();
    String formattedendDate = DateFormat('dd-MMM-yyyy').format(end_date);

    Map data = {
      'UserId' : username,
      'ReasonCode' : '01',
      'ReqStartDate' : fromDateController.value.text,
      'ReqEndDate' : toDateController.value.text,
      'EntryRemarks' : enteryourRemarkController.value.text,
    };
    _api.passportreqApi(data).then((value) async {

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
            msg: 'Successfully Submitted',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        Get.toNamed(RouteName.mypassportreqtabContainerScreen);

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  Future<void> getpassportrequest(type) async {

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
      'ReasonCode' : '01',
      'fromdate' : formatdesiredDate,
      'toDate' : formattedDate,
      'FilteType' : 'STARTDATE',
    };
    _api.passportrequestApi(data).then((value) async {

      setpassportrequest(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }



  final rxRequestStatus = Status.LOADING.obs ;
  final passportrequest = PassportReqModel().obs ;
  RxString error = ''.obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value ;
  void setpassportrequest(PassportReqModel _value) => passportrequest.value = _value ;
  void setError(String _value) => error.value = _value ;


}