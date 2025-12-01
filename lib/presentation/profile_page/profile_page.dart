import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/login/login_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oxive/res/routes/routes_name.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key})
      : super(
    key: key,
  );

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final loginVM = Get.put(LoginViewModel()) ;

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
      username = sp.getString('cus_name');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: Text('Profile'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(left: 16.0,top: 10.0),
              // margin: EdgeInsets.all(16.0),
              child: Text('Profile',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600)),
            ),
            Container(
              padding: EdgeInsets.all(16.0),
              margin: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Color(0xFF0092F2),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(''),
                    radius: 30.0,
                  ),
                  SizedBox(width: 16.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'ID:02042024',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              // padding: EdgeInsets.all(10.0),
              margin: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.person,color: Color(0xff0092F2)),
                    title: Text('My Account'),
                    subtitle: Text('Make changes to your account',style: TextStyle(color: Color(0xffABABAB))),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.myAccount);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.lock,color: Color(0xff0092F2)),
                    title: Text('Reset Password'),
                    subtitle: Text('Change your current password',style: TextStyle(color: Color(0xffABABAB))),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                    Navigator.pushNamed(context, RouteName.resetPassword);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.notifications,color: Color(0xff0092F2)),
                    title: Text('Notifications'),
                    subtitle: Text('Manage your notifications at ease',style: TextStyle(color: Color(0xffABABAB))),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.logout,color: Color(0xff0092F2)),
                    title: Text('Log out'),
                    subtitle: Text('Further secure your account for safety',style: TextStyle(color: Color(0xffABABAB)),),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      _showLogoutConfirmationDialog();
                    },
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 16.0),
              // margin: EdgeInsets.all(16.0),
              child: Text('More',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w400)),
            ),
            Container(
              margin: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.notifications,color: Color(0xff0092F2)),
                    title: Text('Help & Support'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {

                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.privacy_tip,color: Color(0xff0092F2)),
                    title: Text('Privacy Notice'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Navigate to Privacy Notice Page
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.favorite_border,color: Color(0xff0092F2)),
                    title: Text('About App'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {

                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await loginVM.logout();
              },
              child: Text("Logout"),
            ),
          ],
        );
      },
    );
  }


}



void main() {
  runApp(MaterialApp(
    home: ProfilePage(),
  ));
}
