import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';


class LauncherScreen extends StatefulWidget {
  @override
  State<LauncherScreen> createState() =>
      _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {


  void initState() {
    // TODO: implement initState
    super.initState();
    startTime();
  }

  startTime() async {
    var duration = new Duration(seconds: 3);
    return new Timer(duration, route);
  }
  route() async {

    SharedPreferences sp = await SharedPreferences.getInstance();
    var username = sp.getString('username');


    if(username != null){

      Navigator.pushNamed(context, RouteName.dashboardContainerScreen);

    }else{
      Navigator.pushNamed(context, RouteName.landingOneScreen);
    }


  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: appTheme.lightBlueA400,
        body: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          decoration: BoxDecoration(
            color: appTheme.lightBlueA400,
            image: DecorationImage(
              image: AssetImage(
                ImageConstant.imgLauncher,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: EdgeInsets.all(20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [_buildHeaderSection(context)],
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(left: 4.h),
      child: Column(
        children: [
          Container(
            height: 150.v,
            width: double.maxFinite,
            margin: EdgeInsets.symmetric(horizontal: 10.h),
            child: Stack(
              alignment: Alignment.center,
              children: [

              Image.asset('assets/images/eblogo.png')

              ],
            ),
          ),
          SizedBox(height: 8.v),
        ],
      ),
    );
  }
}
