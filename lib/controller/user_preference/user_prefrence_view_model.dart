import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/models/login/user_model.dart';

class UserPreference {


  Future<bool> saveUser(UserModel responseModel)async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setInt('user_id', responseModel.user_id!);
    sp.setString('cus_name', responseModel.cus_name.toString());
    sp.setString('type', responseModel.type.toString());
    sp.setString('emp_code', responseModel.emp_code.toString());
  /*
    sp.setBool('emp_code', responseModel.emp_code!);
    sp.setString('emp_name', responseModel.emp_name.toString());
    sp.setString('company', responseModel.company.toString());
    sp.setString('url_string', responseModel.url_string.toString());
    sp.setString('host_name', responseModel.host_name.toString());
    sp.setString('username', responseModel.username.toString());
    sp.setInt('password', responseModel.password!);
    sp.setString('authorization', responseModel.authorization.toString());
    sp.setString('soapaction', responseModel.soapaction.toString());
    sp.setString('api', responseModel.api.toString());  */


    return true ;
  }

  Future<UserModel> getUser()async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    int? user_id = sp.getInt('user_id');
    String? cus_name = sp.getString('cus_name');
    String? type = sp.getString('type');
    String? emp_code = sp.getString('emp_code');
    return  UserModel( user_id: user_id, cus_name: cus_name,type: type,emp_code: emp_code);
  /*
    bool? emp_code = sp.getBool('emp_code');
    String? emp_name = sp.getString('emp_name');
    String? company = sp.getString('company');
    String? url_string = sp.getString('url_string');
    String? host_name = sp.getString('host_name');
    String? username = sp.getString('username');
    int? password = sp.getInt('password');
    String? authorization = sp.getString('authorization');
    String? soapaction = sp.getString('soapaction');
    String? api = sp.getString('api');
    return UserModel(
        user_id: user_id,
        cus_name: cus_name,
        type: type,
        emp_code: emp_code,
        emp_name: emp_name ,
        company: company ,
        url_string: url_string ,
        host_name: host_name,
        username: username,
        password: password ,
        authorization: authorization ,
        soapaction: soapaction,
        api: api,
    );*/
  }

  Future<bool> removeUser()async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.clear();
    return true ;
  }

}