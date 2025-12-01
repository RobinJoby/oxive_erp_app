import 'package:oxive/data/network/network_api_services.dart';

class RegisterRepository {
  final _apiService  = NetworkApiServices() ;

  Future<dynamic> registerApi(var data) async{
    dynamic response = await _apiService;
    return response ;
  }

  Future<dynamic> loginApi(var data) async{
    // dynamic response = await _apiService.postApi(data, AppUrl.mobileloginApi);
    // return response ;
  }

  Future<dynamic> profileApi(var data) async{
    // dynamic response = await _apiService.postApi(data, AppUrl.profileApi);
    // return response ;
  }

  Future<dynamic> userProfileApi(user_id) async{
    // dynamic response = await _apiService.getApi("${AppUrl.getprofileApi}?user_id="+user_id);
    // return response;
  }

}