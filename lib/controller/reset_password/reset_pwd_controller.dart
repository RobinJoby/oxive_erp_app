import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../res/routes/routes_name.dart';




class ResetPwdController extends GetxController {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  final emailInputController = TextEditingController().obs;
  final passwordInputController = TextEditingController().obs;
  final newpasswordInputController = TextEditingController().obs;

  RxBool loading = false.obs;


  void resetpwdApi(context) {
    Map data = {
      'Username' : emailInputController.value.text,
      'OldPassWord' : passwordInputController.value.text,
      'NewPassWord' : newpasswordInputController.value.text,
      'DeviceType' : 'ANJOMY1235'
    };
    _api.resetpwdApi(data).then((value) async {
      loading.value = false;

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

      }else{

        Get.toNamed(RouteName.profilePage);

      }

    }).onError((error, stackTrace){
      loading.value = false ;
    });
  }

}