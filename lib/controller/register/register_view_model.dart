import 'package:flutter/cupertino.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:oxive/repository/register_repository/register_repository.dart';
import 'package:get/get.dart';

import '../../models/login/user_model.dart';
import '../../res/routes/routes_name.dart';
import '../../utils/utils.dart';

class RegisterViewModel extends GetxController {
  final _api = RegisterRepository();

  UserPreference userPreference = UserPreference();

  final firstNameInputController = TextEditingController().obs ;
  final middleNameInputController = TextEditingController().obs ;
  final lastNameInputController = TextEditingController().obs ;
  final dropdownItemList = TextEditingController().obs ;
  final zipcodeInputController = TextEditingController().obs ;
  final addressLineInputController = TextEditingController().obs ;
  final addressLineInput1Controller = TextEditingController().obs ;
  final cityInputController = TextEditingController().obs ;

  RxBool loading = false.obs;

  void loginApi(){
    loading.value = true ;
    Map data = {
      'name' : firstNameInputController.value.text,
    };
    _api.loginApi(data).then((value){
      loading.value = false ;

      if(value['Status'] != true){
        Utils.snackBar('Login', value['Message']);
      }else {




        userPreference.saveUser(value['result']).then((value){

          // releasing resouces because we are not going to use this
          Get.delete<RegisterViewModel>();
         // Get.toNamed(RouteName.otpView);

        }).onError((error, stackTrace){

        });



      }
    }).onError((error, stackTrace){
      loading.value = false ;
      Utils.snackBar('Error', error.toString());
    });
  }
  void registerApi(){
    loading.value = true ;
    Map data = {
      'name' : firstNameInputController.value.text,
      'middle_name' : middleNameInputController.value.text,
      'last_name' : lastNameInputController.value.text
    };
    _api.registerApi(data).then((value){
      loading.value = false ;

      if(value['error'] == true){
        Utils.snackBar('Register', value['message']);
      }else {


        UserModel registerModel = UserModel(

        );

        Utils.toastMessageCenter("Pinpal: DO NOT share this Sign In code. Code "+value['data']['otp'].toString()+".Reply HELP if you didn't request it");


        userPreference.saveUser(registerModel).then((value){

          // releasing resouces because we are not going to use this
          Get.delete<RegisterViewModel>();
         // Get.toNamed(RouteName.otpView);

        }).onError((error, stackTrace){

        });



      }
    }).onError((error, stackTrace){
      loading.value = false ;
      Utils.snackBar('Error', error.toString());
    });
  }

  void profileApi(){
    loading.value = true ;
    userPreference.getUser().then((value) {
      Map data = {
        'user_id' : value.user_id.toString(),
        'name' : firstNameInputController.value.text,
        'middle_name' : middleNameInputController.value.text,
        'last_name' : lastNameInputController.value.text,
        'nationality' : dropdownItemList.value.text,
        'post' : zipcodeInputController.value.text,
        'addressline1' : addressLineInputController.value.text,
        'addressline2' : addressLineInput1Controller.value.text,
        'city' : cityInputController.value.text,

      };
      _api.profileApi(data).then((value){
        loading.value = false ;

        if(value['error'] == true){
          Utils.snackBar('Profile', value['message']);
        }else {

          Utils.snackBar('Profile', value['message']);


          // releasing resouces because we are not going to use this
          Get.delete<RegisterViewModel>();
        //  Get.toNamed(RouteName.homeView);


        }
      }).onError((error, stackTrace){
        loading.value = false ;
        Utils.snackBar('Error', error.toString());
      });

    });
  }

  void userProfileApi(){

    userPreference.getUser().then((value) {

      _api.userProfileApi(value.user_id.toString()).then((value){


        firstNameInputController.value.text = value['data']['name'];
        middleNameInputController.value.text = value['data']['middle_name'];
        lastNameInputController.value.text = value['data']['last_name'];
        dropdownItemList.value.text = value['data'][''];
        zipcodeInputController.value.text = value['data']['dob'];
        addressLineInputController.value.text = value['data']['email'];
        addressLineInput1Controller.value.text = value['data']['email'];
        cityInputController.value.text = value['data']['email'];


      }).onError((error, stackTrace){

      });
    });

  }

}