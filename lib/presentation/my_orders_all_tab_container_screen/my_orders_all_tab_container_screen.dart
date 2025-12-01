import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oxive/presentation/dashboard_container_screen/dashboard_container_screen.dart';
import 'package:oxive/presentation/my_delivery_screen/widgets/filter_screen.dart';
import 'package:oxive/presentation/my_orders_all_tab_container_screen/widget/filtermyorders.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../dashboard_page/dashboard_page.dart';
import '../my_orders_pending_page/my_orders_pending_page.dart';
import '../../controller/neworder/neworder_view_model.dart';
import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:oxive/controller/neworder/neworder_view_model.dart';
import '../my_orders_pending_page/widgets/orderdetails_item_widget.dart'; // ignore_for_file: must_be_immutable
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';

class MyOrdersAllTabContainerScreen extends StatefulWidget {

  String nav;

  MyOrdersAllTabContainerScreen({Key? key, required this.nav})
      : super(key: key);

  @override
  MyOrdersAllTabContainerScreenState createState() =>
      MyOrdersAllTabContainerScreenState();
}

class MyOrdersAllTabContainerScreenState
    extends State<MyOrdersAllTabContainerScreen> with TickerProviderStateMixin {
  final viewlistVM = Get.put(NeworderViewModel());
  GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  final neworderVM = Get.put(NeworderViewModel());
  late TabController tabviewController;

  @override
  void initState() {
    super.initState();
    viewlistVM.getmyorderdata(context,false,'ALL');
    getuserinfo();
  }
  var usertype;
  void getuserinfo() async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      usertype = sp.getString('type');
    });
  }

  _onBackPressed() {
    if (widget.nav == "neworder") {
      neworderVM.getprojectdata();
      Get.offAll(() => DashboardContainerScreen());
    } else {
      Navigator.of(context).pop();
    }
  }

  int tabindex = 0;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool? result = await _onBackPressed();
        if (result == null) {
          result = false;
        }
        return result!;
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              _onBackPressed();
            },
          ),
          title: Text('My Orders', style: TextStyle(color: Colors.black)),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Filtermyorders()),
                  );
                },
                icon: Icon(Icons.filter_list)
            )
          ],
        ),
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              // _buildStackSection(context),
              Expanded(
                child: ContainedTabBarView(
                  tabs: [
                    Text('All'),
                    Text('Pending'),
                    Text('Approved'),
                    Text('Rejected'),
                    Text('Re-Confirm'),
                  ],
                  views: [
                    _buildTabView('ALL'),
                    _buildTabView('PENDING'),
                    _buildTabView('APPROVED'),
                    _buildTabView('REJECTED'),
                    _buildTabView('RE-CONFIRM'),
                  ],
                  onChange: (index) {
                    setState(() {
                      tabindex = index;
                    });
                    if (index == 0) {
                      viewlistVM.getmyorderdata(context,false,'ALL');
                    } else if (index == 1) {
                      viewlistVM.getmyorderdata(context,false,'PENDING');
                    } else if (index == 2) {
                      viewlistVM.getmyorderdata(context,false,'APPROVED');
                    } else if (index == 3) {
                      viewlistVM.getmyorderdata(context,false,'REJECTED');
                    } else {
                      viewlistVM.getmyorderdata(context,false,'RE-CONFIRM');
                    }
                    print(index);
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  Widget _buildTabView(String status) {
    return Obx(() {
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.maxFinite,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 24.h,
                        right: 20.h,
                      ),
                      child: Row(
                        children: [_buildOrderDetails(context)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
          ],
        ),
      );
    });
  }

  Widget _buildOrderDetails(BuildContext context) {
    return Expanded(
      child: viewlistVM.myorder.value.data != null
          ? ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: viewlistVM.myorder.value.data!.length,
        itemBuilder: (context, index) {
          return OrderdetailsItemWidget(
            tab_id:tabindex,
            order_number: viewlistVM.myorder.value.data![index].order_no!,
            customer_code: viewlistVM.myorder.value.data![index].customer_code!,
            status: viewlistVM.myorder.value.data![index].status!,
            project_name: viewlistVM.myorder.value.data![index].project_name!,
            order_date: viewlistVM.myorder.value.data![index].order_date!,
            order_qty: viewlistVM.myorder.value.data![index].order_qty!.toString(),
            reconfirm_date: viewlistVM.myorder.value.data![index].reconfirm_date?.toString() ?? '',
            reconfirm_remark: viewlistVM.myorder.value.data![index].reconfirm_remark.toString(),
          );
        },
      )
          : Center(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Text('No Data Found'),
        )
        
        // CircularGradientSpinner(
        //   color: Colors.blue,
        //   size: 50,
        //   strokeWidth: 5,
        // ),
      ),
    );
  }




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
      default:
        return DefaultWidget();
    }
  }
}
