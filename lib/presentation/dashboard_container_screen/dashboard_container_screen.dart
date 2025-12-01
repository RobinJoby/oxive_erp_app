import 'package:flutter/material.dart';
import 'package:oxive/presentation/app_navigation_screen/app_navigation_screen.dart';
import 'package:oxive/presentation/profile_page/profile_page.dart';
import 'package:oxive/presentation/new_order_screen/new_order_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import '../../res/routes/routes.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../dashboard_page/dashboard_page.dart';

class DashboardContainerScreen extends StatefulWidget {
  DashboardContainerScreen({Key? key})
      : super(
    key: key,
  );

  @override
  DashboardContainerScreenState createState() =>
      DashboardContainerScreenState();
}

class DashboardContainerScreenState extends State<DashboardContainerScreen> {

  @override
  void initState() {
    super.initState();
    getuserinfo();
  }
  var usertype;
  void getuserinfo() async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      usertype = sp.getString('type');
    });
  }

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DashboardPage(),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(right: 2.h),
        child: _buildBottomBar(context),
      ),
    );
  }

  /// Section Widget
  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(
      onChanged: (BottomBarEnum type) {
        String route = getCurrentRoute(type);
        if (type == BottomBarEnum.Addneworder) {
          if (usertype == 'CUSTOMER') {
            Navigator.pushNamed(context, route);
          } else {
            Get.snackbar('Access Denied','',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.blue[400],
                colorText: Colors.white);
          }
        } else {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }

  ///Handling route based on bottom click actions
  String getCurrentRoute(BottomBarEnum type) {
    switch (type) {
      case BottomBarEnum.Home:
        return RouteName.dashboardContainerScreen;
      case BottomBarEnum.Addneworder:
        return RouteName.newOrderScreen;
      case BottomBarEnum.Profile:
        return RouteName.profilePage;
      default:
        return RouteName.dashboardContainerScreen;
    }
  }

  ///Handling page based on route
  Widget getCurrentPage(String currentRoute) {
    switch (currentRoute) {
      case RouteName.dashboardContainerScreen:
        return DashboardPage();
      case RouteName.appNavigationScreen:
        return AppNavigationScreen();
      case RouteName.newOrderScreen:
        return NewOrderScreen();
      case RouteName.profilePage:
        return ProfilePage();
      default:
        return DefaultWidget();
    }
  }
}