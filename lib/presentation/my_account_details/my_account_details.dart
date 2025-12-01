import 'package:flutter/material.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import '../../controller/login/login_view_model.dart';
import '../../controller/neworder/neworder_view_model.dart';


class AccountDetails extends StatefulWidget {
  const AccountDetails({Key? key})
      : super(
    key: key,
  );

  @override
  State<AccountDetails> createState() => _AccountDetailsState();
}

class _AccountDetailsState extends State<AccountDetails> {

  final loginVM = Get.put(LoginViewModel()) ;

  var custname;
  var custcode;
  var username;

  void initState() {
    // TODO: implement initState
    super.initState();
    loginVM.getdashboarddata();
    getuserinfo();
  }

  void getuserinfo() async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      username = sp.getString('username');
      custname = sp.getString('cus_name');
      custcode = sp.getString('user_id');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        leading: IconButton(
        icon: Icon(Icons.arrow_back),
    onPressed: () {
    Navigator.of(context).pop();
    },
    ),
    ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(left: 18.0,top: 10.0,right: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 14),
                  Text('User Name :',style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.w400)),
                  SizedBox(height: 14),
                  Container(
                    width: 400.0,
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: Colors.grey, // Border color
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      username,
                      style: TextStyle(
                        fontSize: 13.0, // Text size
                        color: Colors.black, // Text color
                      ),
                    ),
                  ),
                  SizedBox(height: 14),
                  Text('Customer Name :',style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.w400)),
                  SizedBox(height: 14),
                  Container(
                    width: 400.0,
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: Colors.grey, // Border color
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      custname,
                      style: TextStyle(
                        fontSize: 13.0, // Text size
                        color: Colors.black, // Text color
                      ),
                    ),
                  ),
                  SizedBox(height: 14),
                  Text('Customer Code :',style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.w400)),
                  SizedBox(height: 14),
                  Container(
                    width: 400.0,
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: Colors.grey, // Border color
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      custcode,
                      style: TextStyle(
                        fontSize: 13.0, // Text size
                        color: Colors.black, // Text color
                      ),
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}