import 'package:flutter/material.dart';
import 'package:oxive/models/approval_request/appvr_req_model.dart';
import 'package:oxive/models/approval_request/appvreqvalues_model.dart';
import 'package:oxive/res/routes/routes_name.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';


class ApprvreqViewModel extends GetxController {
  final _api = LoginRepository();
  UserPreference userPreference = UserPreference();
  final RemarkController = TextEditingController().obs;

  RxString error = ''.obs;
  final approvereq = AppvrReqModel().obs;
  final approvereqvalue = AppvreqvaluesModel().obs;
  RxBool loading = false.obs;

  Future<void> getapprovereq() async {
    loading.value = true;
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');

    Map data = {
      'Username': username,

    };

    try {
      final value = await _api.approvereqApi(data);
      setapprovereq(value);
      loading.value = false;
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }
  }

  Future<void> getapprovereqvalue(approvalItemType,context,loading_status) async {
    loading.value = true;
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    print(approvalItemType);

    Map data = {
      'Username': username,
      'ApprovalItemType': approvalItemType,
    };

    try {
      final value = await _api.approvereqvalueApi(data);
      setapprovereqvalue(value);
      loading.value = false;
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }
  }


  Future<void> approveApi(String value, String year, String itemid, String id, String approvereq, BuildContext context) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    var username = sp.getString('username');

    Map data = {
      'Username': username,
      'ApprovalItemID': itemid,
      'ApprovalItemType': id,
      'DocFinYearId': year,
      'DocumentNo': value,
      'ApprovalStatus': approvereq,
      'ApprovalRemarks': RemarkController.value.text,
    };

    try {
      loading.value = true;
      final response = await _api.approveApi(data);
      loading.value = false;

      if (response['Status'] == true) {
        Fluttertoast.showToast(
            msg: 'Successfully Accepted',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        // Remove the updated item from the list
        approvereqvalue.update((val) {
          val?.data?.removeWhere((item) =>
          item.value1 == value &&
              item.finyearid.toString() == year &&
              item.item_id == itemid &&
              item.id == id
          );
        });

        RemarkController.value.text = '';
      } else {
        Fluttertoast.showToast(
            msg: response['Message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );
      }
    } catch (error) {
      loading.value = false;
      print(error);
      Fluttertoast.showToast(
          msg: 'An error occurred',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
    }
  }

  void setError(String _value) => error.value = _value;
  void setapprovereq(AppvrReqModel _value) => approvereq.value = _value;
  void setapprovereqvalue(AppvreqvaluesModel _value) => approvereqvalue.value = _value;

}