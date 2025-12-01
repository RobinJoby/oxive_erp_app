import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:oxive/models/myorder/orderdetails_model.dart';
import 'package:oxive/repository/login_repository/login_repository.dart';
import 'package:oxive/controller/user_preference/user_prefrence_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/response/status.dart';
import '../../models/myorder/myorder_model.dart';
import '../../res/routes/routes_name.dart';
import 'package:oxive/models/project/project_model.dart';
import 'package:oxive/models/project/projectproduct_model.dart';
import '../../presentation/my_orders_all_tab_container_screen/my_orders_all_tab_container_screen.dart';


class NeworderViewModel extends GetxController {

  final _api = LoginRepository();

  UserPreference userPreference = UserPreference();



  final entrydateInputController = TextEditingController().obs;

  final stuctrevalueController =TextEditingController().obs;

  final supplydateInputController = TextEditingController().obs;

  final emailInputController = TextEditingController().obs;

  final floorCodeController = TextEditingController().obs;

  final floorController = TextEditingController().obs;

  final egjemsvalueoneController = TextEditingController().obs;

  final nameController = TextEditingController().obs;

  final projectCodeController = TextEditingController().obs;

  final locationController = TextEditingController().obs;

  final name1Controller = TextEditingController().obs;

  final name2Controller = TextEditingController().obs;

  final productCodeController = TextEditingController().obs;

  final productNameController = TextEditingController().obs;

  final rewindController = TextEditingController().obs;

  final yourremarksvaluController = TextEditingController().obs;

  final enterquantityvaController = TextEditingController().obs;

  final enterthecountController = TextEditingController().obs;

  final timeController = TextEditingController().obs;

  final egstuctrevalueController = TextEditingController().obs;

  final searchController = TextEditingController().obs;

  final entertheqtyvaluController = TextEditingController().obs;

  final entertheController = TextEditingController().obs;

  final entertheqtyvalu1Controller = TextEditingController().obs;

  final enteryourRemarkController = TextEditingController().obs;

  final rtapermissionController = TextEditingController().obs;

  final municiplaityAppDateTime = TextEditingController().obs;

  final contractNoController = TextEditingController().obs;

  final stationCodeController = TextEditingController().obs;

  final iceRateCodeController = TextEditingController().obs;

  final temperatureCodeController = TextEditingController().obs;

  final entertheqtyPermixerController =TextEditingController().obs;

  final entertheIntervalController =TextEditingController().obs;

  final entertheqtyperhourController =TextEditingController().obs;

  final pumpRateCodeController = TextEditingController().obs;

  final pumpRateController =TextEditingController().obs;

  final placingBoomLengthController = TextEditingController().obs;

  final projectNameController = TextEditingController().obs;

  final toDateController = TextEditingController().obs;

  final fromDateController = TextEditingController().obs;


  RxBool isSelectedSwitch = false.obs;

  RxBool isSelectedSwitch1 = false.obs;

  RxBool isSelectedSwitch2 = false.obs;

  RxBool isSelectedSwitch3 = false.obs;

  RxBool isSelectedSwitch4 = false.obs;

  RxBool isSelectedSwitch41 = false.obs;

  RxBool isSelectedSwitch42 = false.obs;

  RxBool isSelectedSwitch43 = false.obs;

  RxBool isSelectedSwitch5 = false.obs;

  RxBool loading = false.obs;

  void setError(String _value) => error.value = _value;
  RxString error = ''.obs;

  RxString errorText = ''.obs;
  void neworderApi(context) async {

    SharedPreferences sp = await SharedPreferences.getInstance();


    DateTime now_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now_date);

    DateTime now = DateTime.now();
    String formattedTime = DateFormat('h:mm:ss a').format(now);

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');



    Map data = {
      'Username' : username,
      'OrderDate' : formattedDate,
      'CustomerCode' : customercode,
      'ProjectCode' : projectCodeController.value.text,
      'ContractNo' : contractNoController.value.text,
      'StationCode' : stationCodeController.value.text,
      'ProductCodeConcrete' : productCodeController.value.text,
      'ProductRemarks' : yourremarksvaluController.value.text,
      'OrderQty' : enterquantityvaController.value.text,
      'CubeTotalRequested' : enterthecountController.value.text,
      'TechnicanRequiredYN' : isSelectedSwitch.value ? 'Y' : 'N',
      'IceAddedYN' : isSelectedSwitch2.value ? 'Y' : 'N',
      'IceRateCode' : temperatureCodeController.value.text != "" ? temperatureCodeController.value.text : '0',
      'SupplyDateFrom' : supplydateInputController.value.text,
      'SupplyStartDateTime' : formattedTime,
      'StructureTypeCode' : egstuctrevalueController.value.text,
      'FloorCode' : floorCodeController.value.text,
      'MunicipalityApprovedYN' : isSelectedSwitch3.value ? 'Y' : 'N',
      'MuniciplaityAppDateTime' : formattedDateAndTime,
      'PumpAddedYN' : isSelectedSwitch4.value ? 'Y' : 'N',
      'PumpRateCode' : pumpRateCodeController.value.text != "" ? pumpRateCodeController.value.text : '0',
      'PlacingBoomLength' : placingBoomLengthController.value.text != "" ? placingBoomLengthController.value.text : '0',
      'ExtraPipeRequiredYN' : isSelectedSwitch42.value ? 'Y' : 'N',
      'PlacingBoomRequiredYN' : isSelectedSwitch43.value ? 'Y' : 'N',
      'MaxQtyPerMixer' : entertheqtyPermixerController.value.text,
      'RTApermissionAppYN' : isSelectedSwitch5.value ? 'Y' : 'N',
      'RTApermissionImageByte' : '500',
      'OrderRemarks' : enteryourRemarkController.value.text,
      'TwoPumpsRequiredYN'  : isSelectedSwitch41.value ? 'Y' : 'N',
      'IntervalBetweenTwoTrucks' : entertheIntervalController.value.text,
      'PerHourQtyRequired' : entertheqtyperhourController.value.text,
      'DryMixYN' : isSelectedSwitch1.value ? 'Y' : 'N',
    };

    _api.neworderApi(data).then((value) async {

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

        projectCodeController.value.text = '';
        contractNoController.value.text = '';
        // entrydateInputController.value.text = '';
        // egjemsvalueoneController.value.text = '';
        locationController.value.text = '';
        stationCodeController.value.text = '';
        productNameController.value.text = '';
        productCodeController.value.text = '';
        yourremarksvaluController.value.text = '';
        enterquantityvaController.value.text = '';
        enterthecountController.value.text = '';
        temperatureCodeController.value.text = '';
        supplydateInputController.value.text = '';
        timeController.value.text = '';
        stuctrevalueController.value.text = '';
        floorController.value.text = '';
        pumpRateCodeController.value.text = '';
        pumpRateController.value.text = '';
        placingBoomLengthController.value.text = '';
        entertheqtyPermixerController.value.text = '';
        entertheIntervalController.value.text = '';
        entertheqtyperhourController.value.text = '';
        enteryourRemarkController.value.text = '';
        isSelectedSwitch.value = false;
        isSelectedSwitch2.value = false;
        isSelectedSwitch3.value = false;
        isSelectedSwitch4.value = false;
        isSelectedSwitch41.value = false;
        isSelectedSwitch42.value = false;
        isSelectedSwitch43.value = false;
        isSelectedSwitch5.value = false;
        isSelectedSwitch1.value = false;
        projectdata.value.data = [];
        projectmoredata.value.location = [];




        Get.offAll(() => MyOrdersAllTabContainerScreen(nav: "neworder"));
        // Get.to(MyOrdersAllTabContainerScreen(nav:"neworder"));
      //  Get.toNamed(RouteName.myOrdersAllTabContainerScreen);

      }

    }).onError((error, stackTrace){

      print(error);
      loading.value = false ;
    });

  }

  Future<void> getmyorderdetails(order_number) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');


  // print(order_number);
    Map data = {
      'CustomerCode' : customercode,
      'Username' : username,
      'OrderNo' : order_number,
    };
    _api.myorderdetailsApi(data).then((value) async {

      String orderDate = value.data![0].order_date!;
      DateTime parsedDate = DateTime.parse(orderDate);
      String formattedDate = DateFormat('dd-MMM-yyyy').format(parsedDate);

      entrydateInputController.value.text = formattedDate;

      egjemsvalueoneController.value.text = value.data![0].cus_name!;

      projectCodeController.value.text = value.data![0].project_name!;

      locationController.value.text = value.data![0].location_name!;

      stationCodeController.value.text = value.data![0].station_name!;

      productNameController.value.text = value.data![0].product_des!;

      productCodeController.value.text = value.data![0].product_code!;

      yourremarksvaluController.value.text = value.data![0].product_remarks!;

      enterquantityvaController.value.text = value.data![0].order_qty.toString()!;

      enterthecountController.value.text = value.data![0].no_of_cubes.toString()!;

      isSelectedSwitch1.value = value.data![0].dry_mix! == "Y" ? true : false;

      isSelectedSwitch2.value = value.data![0].ice_add! == "Y" ? true : false;

      isSelectedSwitch.value = value.data![0].tech_req! == "Y" ? true : false;

      temperatureCodeController.value.text = value.data![0].temp_des!;

      String supplyorderDate = value.data![0].supply_date!;
      DateTime supplyparsedDate = DateTime.parse(supplyorderDate);
      String supplyformattedDate = DateFormat('dd-MMM-yyyy').format(supplyparsedDate);

      supplydateInputController.value.text = supplyformattedDate;

      String supplyTime = value.data![0].supply_time!;
      DateTime parsedTime = DateTime.parse(supplyTime);
      String formattedTime = DateFormat('h:mm:ss').format(parsedTime);

      timeController.value.text = formattedTime;

      egstuctrevalueController.value.text = value.data![0].struct_des!;

      floorCodeController.value.text = value.data![0].flr_name!;

      isSelectedSwitch3.value = value.data![0].muncipality! == "Y" ? true : false;

      isSelectedSwitch4.value = value.data![0].pump_add! == "Y" ? true : false;

      pumpRateController.value.text = value.data![0].pump_des!;

      isSelectedSwitch41.value = value.data![0].pump_req! == "Y" ? true : false;

      isSelectedSwitch42.value = value.data![0].extra_pipe_req! == "Y" ? true : false;

      isSelectedSwitch43.value = value.data![0].placing_boom_req! == "Y" ? true : false;

      placingBoomLengthController.value.text = value.data![0].pump_length.toString()!;

      entertheqtyPermixerController.value.text = value.data![0].qty_per_mix.toString()!;

      entertheIntervalController.value.text = value.data![0].interval_time.toString()!;

      entertheqtyperhourController.value.text = value.data![0].per_hr_qty.toString()!;

      isSelectedSwitch5.value = value.data![0].rta_permssn! == "Y" ? true : false;

      enteryourRemarkController.value.text = value.data![0].odr_remarks!;

     // setmyorderdetails(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  Future<void> getmyorderdata(context,loading_status,type) async {
    loading.value = true;
    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    var orderstatus = type;
    DateTime now_date = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now_date);

    String from_date = "26-Aug-2024";



    Map data = {
      'CustomerCode' : customercode,
      'Username' : username,
      'OrderFromDateView' : from_date,
      'OrderToDateView' : formattedDate,
      'OrderDocStatus' : orderstatus,
    };
    try {
      final value = await _api.myorderApi(data);
      setMyOrder(value);
      loading.value = false;
    } catch (error) {
      setError(error.toString());
      loading.value = false;
    }

  }

  Future<void> getfiltermyorder(type) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    var orderstatus = type;

    Map data = {
      'CustomerCode' : customercode,
      'Username' : username,
      'OrderFromDateView' : fromDateController.value.text,
      'OrderToDateView' : toDateController.value.text,
      'OrderDocStatus' : orderstatus,
      'ProjectCode' : projectCodeController.value.text,
    };
    _api.filtermyorderApi(data).then((value) async {

      setfiltermyorder(value);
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

  Future<void> getprojectmoredata(project_code) async {

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');
    var splitdata = project_code.split('-');
    var projectnew_code = splitdata[0];
    var projectnew_enq_no = splitdata[1];

    Map data = {
      'Username' : username,
      'CustomerCode' : customercode,
      'ProjectCode' : projectnew_code,
      'ContractNo' : projectnew_enq_no,
    };
    _api.projectmoredataApi(data).then((value) async {
      setprojectmoredata(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.projectproductApi(data).then((value) async {

      setprojectproduct(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.structurevalueApi(data).then((value) async {

      setstructurevalue(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.floorToCastApi(data).then((value) async {

      setfloorToCast(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.temperatureCodeApi(data).then((value) async {

      settemperatureCode(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.pumpRateCodeApi(data).then((value) async {

      setpumpRateCode(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

    _api.pumpLengthApi(data).then((value) async {

      setpumpLength(value);

    }).onError((error, stackTrace){
      setError(error.toString());

    });

  }

  void approveorderApi(context,order_number,customer_code,type) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);


    Map data = {
      'OrderNo' : order_number,
      'CustomerCode' : customer_code,
      'Status' : 'APPROVED',
      'UserName' : username,
      'AppRejReconfirmRemarks' : 'CUSTOMER REJECTED',
      'ReconfirmNewDate' : formattedDateAndTime
    };

    _api.approveorderApi(data).then((value) async {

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
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Order Status Updated Successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        getmyorderdata(context,true,type);

       // Get.toNamed(RouteName.myOrdersAllTabContainerScreen);

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });
  }

  void rejectorderApi(context,order_number,customer_code,type) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);

    Map data = {
      'OrderNo' : order_number,
      'CustomerCode' : customer_code,
      'Status' : 'REJECTED',
      'UserName' : username,
      'AppRejReconfirmRemarks' : 'CUSTOMER REJECTED',
      'ReconfirmNewDate' : formattedDateAndTime
    };

    _api.rejectorderApi(data).then((value) async {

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
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Order Status Updated Successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        getmyorderdata(context,true,type);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });
  }

  final ReconfirmDateController =TextEditingController().obs;

  final ReconfirmReasonController =TextEditingController().obs;

  void reconfirmorderApi(context,order_number,customer_code,type) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);


    Map data = {
      'OrderNo' :  order_number,
      'CustomerCode' : customer_code,
      'Status' : 'RE-CONFIRM',
      'UserName' : username,
      'AppRejReconfirmRemarks' : ReconfirmReasonController.value.text,
      'ReconfirmNewDate' : ReconfirmDateController.value.text
    };
    _api.reconfirmorderApi(data).then((value) async {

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
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Order Status Updated Successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );

        getmyorderdata(context,true,type);

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  void reconfirmAcceptApi(context,order_number,type) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);


    Map data = {
      'OrderNo' :  order_number,
      'CustomerCode' : customercode,
      'Status' : 'CU-ACCEPTED',
      'UserName' : username,
      'AppRejReconfirmRemarks' : 'CUSTOMER ACCPECTED',
      'ReconfirmNewDate' : formattedDateAndTime
    };
    _api.reconfirmAcceptApi(data).then((value) async {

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
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Order Status Updated Successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        getmyorderdata(context,true,type);

      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }

  void reconfirmRejectApi(context,order_number,type) async{

    SharedPreferences sp = await SharedPreferences.getInstance();

    var username = sp.getString('username');
    var customercode = sp.getString('user_id');

    DateTime now_date_time = DateTime.now();
    String formattedDateAndTime = DateFormat('dd-MMM-yyyy h:mm:ss a').format(now_date_time);


    Map data = {
      'OrderNo' :  order_number,
      'CustomerCode' : customercode,
      'Status' : 'CU-REJECTED',
      'UserName' : username,
      'AppRejReconfirmRemarks' : 'CUSTOMER ACCPECTED',
      'ReconfirmNewDate' : formattedDateAndTime
    };
    // print(data);
    _api.reconfirmRejectApi(data).then((value) async {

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
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:  'Order Status Updated Successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        getmyorderdata(context,true,type);
      }
    }).onError((error, stackTrace){
      loading.value = false ;
    });

  }





  final rxRequestStatus = Status.LOADING.obs ;
  final myorder =MyorderModel().obs ;
  final myorderdetails = OrderdetailsModel().obs ;
  final projectdata =ProjectModel().obs ;
  final projectmoredata= ProjectproductModel().obs ;
  final projectproduct= ProjectproductModel().obs ;
  final structurevalue= ProjectproductModel().obs ;
  final floorToCast= ProjectproductModel().obs ;
  final temperatureCode = ProjectproductModel().obs ;
  final pumpRateCode = ProjectproductModel().obs ;
  final pumpLength = ProjectproductModel().obs ;

  // RxString error = ''.obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value ;
  void setMyOrder(MyorderModel _value) => myorder.value = _value ;
  void setfiltermyorder(MyorderModel _value) => myorder.value = _value ;
  void setmyorderdetails(OrderdetailsModel _value) => myorderdetails.value = _value;
  void setprojectdata(ProjectModel _value) {
    projectdata.value = _value ;
  }
  void setprojectmoredata(ProjectproductModel _value) {
    locationController.value.text = projectdata.value.data![0].location_name!;
    projectmoredata.value = _value;
  }
  void setprojectproduct(ProjectproductModel _value) => projectproduct.value = _value;
  void setstructurevalue(ProjectproductModel _value) => structurevalue.value = _value;
  void setfloorToCast(ProjectproductModel _value) => floorToCast.value = _value;
  void settemperatureCode(ProjectproductModel _value) => temperatureCode.value = _value;
  void setpumpRateCode(ProjectproductModel _value) => pumpRateCode.value = _value;
  void setpumpLength(ProjectproductModel _value) => pumpLength.value = _value;


// void setError(String _value) => error.value = _value ;

}