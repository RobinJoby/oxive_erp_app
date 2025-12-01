import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/response/status.dart';
import '../../models/dashboard/dashboard_model.dart';
import '../../res/routes/routes_name.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:device_type/device_type.dart';
import 'dart:io';



class LoginViewModel extends GetxController {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  final emailInputController = TextEditingController().obs;
  final passwordInputController = TextEditingController().obs;

  RxBool loading = false.obs;
  late FirebaseMessaging _firebaseMessaging;
  String deviceType = 'Unknown';
  String? token;
  void loginApi(context) async {

    if (Platform.isAndroid) {
      deviceType = 'Android';
    } else if (Platform.isIOS) {
      deviceType = 'iOS';
    } else {
      deviceType = 'Unknown';
    }

    //token = 'null';
    _firebaseMessaging = FirebaseMessaging.instance;

    if(deviceType == 'Android') {
      _firebaseMessaging.getToken().then((String? _deviceToken) {
        token = _deviceToken;

        Map data = {
          'Username': emailInputController.value.text,
          'Password': passwordInputController.value.text,
          'CalledModule': 'READYMIX',
          'DeviceId': token,
          'DeviceType': deviceType
        };
        _api.loginApi(data).then((value) async {
          loading.value = false;


          if (value['Status'] != true) {
            Fluttertoast.showToast(
                msg: value['Message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0
            );
          } else {
            SharedPreferences sp = await SharedPreferences.getInstance();


            sp.setString('user_id',
                value['result'][0]['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_CODE']
                    .toString());
            sp.setString('cus_name',
                value['result'][0]['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_NAME']
                    .toString());
            sp.setString('username', emailInputController.value.text);
            sp.setString('type',
                value['result'][0]['AD_MOB_USER_MASTER']['AD_MOB_UM_USER_TYPE']
                    .toString());
            sp.setString('emp_code',
                value['result'][0]['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE']
                    .toString());

            Get.toNamed(RouteName.dashboardContainerScreen);
          }
        }).onError((error, stackTrace) {
          loading.value = false;
        });
      });
    }else{

      NotificationSettings settings = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );


      var apnsToken = await FirebaseMessaging.instance.getAPNSToken();


      _firebaseMessaging.getAPNSToken().then((String? _deviceToken) {




      Map data = {
        'Username': emailInputController.value.text,
        'Password': passwordInputController.value.text,
        'CalledModule': 'READYMIX',
        'DeviceId': apnsToken,
        'DeviceType': deviceType
      };
      _api.loginApi(data).then((value) async {
        loading.value = false;

        if (value['Status'] != true) {
          Fluttertoast.showToast(
              msg: value['Message'],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0
          );
        } else {
          SharedPreferences sp = await SharedPreferences.getInstance();


          sp.setString('user_id',
              value['result'][0]['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_CODE']
                  .toString());
          sp.setString('cus_name',
              value['result'][0]['AD_MOB_USER_MASTER']['SALES_CUS_CUSTOMER_NAME']
                  .toString());
          sp.setString('username', emailInputController.value.text);
          sp.setString('type',
              value['result'][0]['AD_MOB_USER_MASTER']['AD_MOB_UM_USER_TYPE']
                  .toString());
          sp.setString('emp_code',
              value['result'][0]['AD_MOB_USER_MASTER']['HR_EMP_EMPLOYEE_CODE']
                  .toString());

          Get.toNamed(RouteName.dashboardContainerScreen);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
      });

      });

    }

  }

  Future<void> getdashboarddata() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');


    var type = sp.getString('type');


    Map data = {
      'Username' : username,
      'CalledModule' : 'READYMIX',
    };
    _api.dashboardApi(data).then((value) async {
      // setRxRequestStatus(Status.COMPLETED);

      setDashBoard(value);

    }).onError((error, stackTrace){
      setError(error.toString());
     // setRxRequestStatus(Status.ERROR);

    });

  }

  Future<void> logout() async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    await sp.clear();

    Get.offAllNamed(RouteName.signInScreen);
  }


  final rxRequestStatus = Status.LOADING.obs ;
  final dashboard =DashboardModel().obs ;
  RxString error = ''.obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value ;
  void setDashBoard(DashboardModel _value) => dashboard.value = _value ;
  void setError(String _value) => error.value = _value ;


}