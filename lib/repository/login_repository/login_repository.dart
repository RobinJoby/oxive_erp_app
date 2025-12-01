import 'package:oxive/data/network/network_api_services.dart';
import 'package:oxive/models/approval_request/appvr_req_model.dart';
import 'package:oxive/models/approval_request/appvreqvalues_model.dart';
import 'package:oxive/models/barcode_scanner/assetdata_model.dart';
import 'package:oxive/models/barcode_scanner/barcode_data_model.dart';
import 'package:oxive/models/cscTestResult/csctestresult_model.dart';
import 'package:oxive/models/deliverynoteaccept/deliveryaccept_model.dart';
import 'package:oxive/models/leave_balance/leavebalance_model.dart';
import 'package:oxive/models/leaverequest/leave_req_model.dart';
import 'package:oxive/models/levreqappr_model/levreqappr_model.dart';
import 'package:oxive/models/my_delivery_note/delivery_note_model.dart';
import 'package:oxive/models/my_odrPros_model/odrIPFdeliverynote_model.dart';
import 'package:oxive/models/my_odrPros_model/orderInProcess_model.dart';
import 'package:oxive/models/passport_request/passport_req_model.dart';
import 'package:oxive/models/passportreqappr_model/passportreqappr_model.dart';
import 'package:oxive/models/trackmydelivery/trackmydelivery_model.dart';
import 'package:oxive/models/trackmydelivery/trackmydeliverymap_model.dart';

import '../../models/dashboard/dashboard_model.dart';
import 'package:oxive/models/project/project_model.dart';
import '../../models/login/user_model.dart';
import '../../models/myorder/myorder_model.dart';
import '../../res/app_url/app_url.dart';
import 'package:oxive/models/project/projectproduct_model.dart';
import 'package:oxive/models/myorder/orderdetails_model.dart';


class LoginRepository {
  final _apiService  = NetworkApiServices() ;


  Future<dynamic> loginApi(var data) async{
     dynamic response = await _apiService.postApi(data, AppUrl.loginApi);
     return response ;
  }

  Future<dynamic> resetpwdApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.resetpwdApi);
    return response ;
  }

  Future<DashboardModel> dashboardApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.dashboardApi);

    return DashboardModel.fromJson(response) ;
  }

  Future<dynamic> neworderApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.neworderApi);
    return (response) ;
  }

  Future<MyorderModel> myorderApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.myorderApi);

    return MyorderModel.fromJson(response) ;
  }

  Future<MyorderModel> filtermyorderApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.filtermyorderApi);

    return MyorderModel.fromJson(response) ;
  }

  Future<OrderdetailsModel> myorderdetailsApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.myorderdetailsApi);

    return OrderdetailsModel.fromJson(response) ;
  }

  Future<ProjectModel> projectApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.projectApi);

    return ProjectModel.fromJson(response) ;
  }

  Future<ProjectproductModel> projectmoredataApi(var location) async{
    dynamic response = await _apiService.postApi(location,AppUrl.projectmoredataApi);
     // print(response['SL_STATION_MASTER']);
     // print('gkhjg');

    return ProjectproductModel.fromJson(response) ;
  }

  Future<ProjectproductModel> projectproductApi(var cncr) async{
    dynamic response = await _apiService.postApi(cncr,AppUrl.projectproductApi);

    return ProjectproductModel.fromJson(response) ;
  }
  Future<ProjectproductModel> projectproductcodeApi(var cncr) async{
    dynamic response = await _apiService.postApi(cncr,AppUrl.projectproductcodeApi);

    return ProjectproductModel.fromJson(response) ;
  }

  Future<ProjectproductModel> structurevalueApi(var element_type) async{
    dynamic response = await _apiService.postApi(element_type,AppUrl.structurevalueApi);

    return ProjectproductModel.fromJson(response) ;
  }

  Future<ProjectproductModel> floorToCastApi(var floor_master) async{
    dynamic response = await _apiService.postApi(floor_master,AppUrl.floorToCastApi);

    return ProjectproductModel.fromJson(response) ;
  }

  Future<ProjectproductModel> temperatureCodeApi(var temperature) async{
    dynamic response = await _apiService.postApi(temperature,AppUrl.temperatureCodeApi);

    return ProjectproductModel.fromJson(response) ;
  }

  Future<ProjectproductModel> pumpRateCodeApi(var pump) async{
    dynamic response = await _apiService.postApi(pump,AppUrl.pumpRateCodeApi);

    return ProjectproductModel.fromJson(response);
  }

  Future<ProjectproductModel> pumpLengthApi(var boomlength) async{
    dynamic response = await _apiService.postApi(boomlength,AppUrl.pumpLengthApi);

    return ProjectproductModel.fromJson(response) ;
  }

  Future<dynamic> approveorderApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.approveorderApi);
    return response ;
  }

  Future<dynamic> rejectorderApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.rejectorderApi);
    return response ;
  }

  Future<dynamic> reconfirmorderApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.reconfirmorderApi);
    return response ;
  }

  Future<dynamic> reconfirmAcceptApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.reconfirmAcceptApi);
    return response ;
  }

  Future<dynamic> reconfirmRejectApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.reconfirmRejectApi);
    return response ;
  }

  Future<DeliveryNoteModel> mydeliveryApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.mydeliveryApi);
    // print(response);
    return DeliveryNoteModel.fromJson(response) ;

  }

  Future<DeliveryNoteModel> filtermydeliveryApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.filtermydeliveryApi);
    // print(response);
    return DeliveryNoteModel.fromJson(response) ;

  }

  Future<OrderinprocessModel> orderInProcessApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.orderInProcessApi);
    // print(response);
    return OrderinprocessModel.fromJson(response) ;

  }

  Future<OrderinprocessModel> filtermyorderinprocessApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.filtermyorderinprocessApi);
    // print(response);
    return OrderinprocessModel.fromJson(response) ;

  }

  Future<TrackmydeliveryModel> trackmydeliveryApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.trackmydeliveryApi);
    return TrackmydeliveryModel.fromJson(response) ;

  }

 /* Future<TrackmydeliverymapModel> trackmydeliverymapApi() async{
    dynamic response = await _apiService.getApi('https://saasinfomedia.com/oxive/tracking.php');
    print(response);
    return TrackmydeliverymapModel.fromJson(response);
  }*/


  Future<TrackmydeliverymapModel> trackmydeliverymapApi(var data) async{
    dynamic response = await _apiService.postApiInsert(data,AppUrl.trackmydeliverymapApi);
    return TrackmydeliverymapModel.fromJson(response);

  }



  Future<DeliveryacceptModel> deliverynoteacceptApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.deliverynoteacceptApi);
    return DeliveryacceptModel.fromJson(response) ;

  }

  Future<CsctestresultModel> cscTestResultApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.cscTestResultApi);
    return CsctestresultModel.fromJson(response) ;

  }

  Future<dynamic> dvyacceptformApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.dvyacceptUpdateformApi);

    return response;
  }

  Future<OdripfdeliverynoteModel> deliverynoteApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.deliverynoteApi);

    return OdripfdeliverynoteModel.fromJson(response) ;
  }

  Future<dynamic> leavereqApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.leavereqApi);
    return response ;
  }

  Future<LeaveReqModel> leaverequestApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.leaverequestApi);

    return LeaveReqModel.fromJson(response) ;
  }

  Future<LeavebalanceModel> leavebalanceApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.leavebalanceApi);

    return
    LeavebalanceModel.fromJson(response) ;
  }

  Future<LevreqapprModel> levreqapprApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.levreqapprApi);
    return LevreqapprModel.fromJson(response) ;
  }

  Future<dynamic> leavereqapprApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.leavereqapprApi);
     // print(response);
    return response ;
  }

  Future<dynamic> leavereqrejectApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.leavereqrejectApi);
    // print(response);
    return response ;
  }

  Future<dynamic> passportreqApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.passportreqApi);
    return response ;
  }

  Future<PassportReqModel> passportrequestApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.passportrequestApi);

    return PassportReqModel.fromJson(response) ;
  }

  Future<dynamic> passportreqapprApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.passportreqapprApi);
    // print(response);
    return response ;
  }

  Future<PassportreqapprModel> passreqapprApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.passreqapprApi);
    return PassportreqapprModel.fromJson(response) ;
  }

  Future<dynamic> passportreqrejectApi(var data) async{
    dynamic response = await _apiService.postApi(data, AppUrl.passportreqrejectApi);
    // print(response);
    return response ;
  }

  Future<BarcodeDataModel> barcodedataApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.barcodedataApi);
    return BarcodeDataModel.fromJson(response) ;

  }

  Future<AssetdataModel> assetdataApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.assetdataApi);
    return AssetdataModel.fromJson(response) ;

  }

  Future<AppvrReqModel> approvereqApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.approvereqApi);
    return AppvrReqModel.fromJson(response) ;

  }

  Future<AppvreqvaluesModel> approvereqvalueApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.approvereqvalueApi);
    return AppvreqvaluesModel.fromJson(response) ;

  }

  Future<dynamic> approveApi(var data) async{
    dynamic response = await _apiService.postApi(data,AppUrl.approveApi);
    return (response) ;
  }

}