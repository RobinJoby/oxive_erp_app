import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:oxive/models/project/project_model.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/models/my_delivery_note/delivery_note_model.dart';



class MydeliveryViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  final toDateController = TextEditingController().obs;
  final fromDateController = TextEditingController().obs;
  final projectNameController = TextEditingController().obs;
  final projectdata =ProjectModel().obs ;

  RxString error = ''.obs;
  final mydelivery= DeliveryNoteModel().obs;



  Future<void> getmydelivery() async {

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

    Map data = {
      'Username' : username,
      'FromDate' : formatdesiredDate,
      'ToDate' : formattedDate,
      'CustomerCode' : customercode,
    };
    _api.mydeliveryApi(data).then((value) async {

      setmydelivery(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getfiltermydelivery() async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    // var splitdata = project_code.split('-');
    // var projectnew_code = splitdata[0];
    DateTime today = DateTime.now();
    DateTime desiredDate = DateTime(
      today.year,
      today.month,
      today.day-25,
    );
    String formatdesiredDate = DateFormat('dd-MMM-yyyy').format(desiredDate);
    DateTime now_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now_date);

    Map data = {
      'Username' : username,
      'FromDate' : fromDateController.value.text,
      'ToDate' : toDateController.value.text,
      'CustomerCode' : customercode,
      'ProjectCode' : projectNameController.value.text,
    };
    _api.filtermydeliveryApi(data).then((value) async {

      setfiltermydelivery(value);
      fromDateController.value.text = '';
      toDateController.value.text = '';
      projectNameController.value.text = '';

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

  void setprojectdata(ProjectModel _value) {
    projectdata.value = _value ;
  }
  void setError(String _value) => error.value = _value;

  void setmydelivery(DeliveryNoteModel _value) => mydelivery.value = _value ;
  void setfiltermydelivery(DeliveryNoteModel _value) => mydelivery.value = _value ;
}