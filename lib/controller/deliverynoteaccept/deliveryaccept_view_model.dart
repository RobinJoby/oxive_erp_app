import 'package:flutter/material.dart';
import 'package:oxive/models/deliverynoteaccept/deliveryaccept_model.dart';
import 'package:oxive/res/routes/routes_name.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fluttertoast/fluttertoast.dart';


class DeliveryacceptViewModel {
  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();

  RxString error = ''.obs;
  final deliverynoteaccept = DeliveryacceptModel().obs;
  RxBool loading = false.obs;

  final quantityInputController = TextEditingController().obs;

  final remarksInputController = TextEditingController().obs;
  final signatureController = TextEditingController().obs;


  Future<void> getdeliverynoteaccept(context,loading_status) async {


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
      'ProjectCode' : 'NOTAPPLICABLE',
      'callingFrom' : 'MENU',
      'CustomerAcceptYN' : 'N',
    };
    _api.deliverynoteacceptApi(data).then((value) async {

      setdeliverynoteaccept(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }


  void dvyacceptformApi(context,dn_number,finyearId) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');


    Map data = {
      'CustomerCode' : customercode,
      'Username' : username,
      'UpdateTypeStatus' : 'ACCEPTED',
      'AcceptedBy' : username,
      'AcceptedOrRejectedRemarks' : remarksInputController.value.text,
      'RejectedQtySign' : quantityInputController.value.text,
      'DeliveryRemarks' : 'SampleDel Remarks',
      'DelieryNoteNo' : dn_number,
      'FinYearID' : finyearId,
      'AcceptedSign' : 'yes',
    };

    print(data);
    _api.dvyacceptformApi(data).then((value) async {

      loading.value = false ;



      if(value['SAVEDSTATUS'] == ''){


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

       // Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Accepted successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        remarksInputController.value.text = '' ;
        quantityInputController.value.text = '' ;
        signatureController.value.text = '' ;

        getdeliverynoteaccept(context,true);
        // Get.toNamed(RouteName.deliveryNoteAcceptScreen);

        Navigator.of(context).pop();

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }


  void setError(String _value) => error.value = _value;

  void setdeliverynoteaccept(DeliveryacceptModel _value) => deliverynoteaccept.value = _value ;

}