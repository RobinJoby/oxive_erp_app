import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../controller/login/login_view_model.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/appbar_trailing_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
// import 'widgets/newordergrid_item_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key})
      : super(
    key: key,
  );

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: AppbarLeadingImage(
            onTap: (){
              Navigator.pushNamed(context, RouteName.profilePage);
            },
            imagePath: ImageConstant.imgMenu,
            margin: EdgeInsets.only(
              left: 29.h,
              bottom: 4.v,
            ),
          ),
          title: Text("CONCRETE INDUSTRIES COMPLEX"),
          centerTitle: true,
          actions: [
            Container(

              child: Row(
                children: [
                  AppbarTrailingImage(
                    imagePath: ImageConstant.imgNotificationIcon,
                    margin: EdgeInsets.only(right: 30.h),
                  )
                ],
              ),
            )
          ],
        ),
        body: SingleChildScrollView(
          //  height: MediaQuery.of(context).size.height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(

                child: Container(

                  margin: EdgeInsets.only(
                    top: 24.h,
                    left: 24.h,
                    right: 20.h,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 2.h),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome, "+username,
                              style: CustomTextStyles.bodyLargeErrorContainer,
                            ),
                            SizedBox(height: 30.v),
                            _buildNewOrderGrid(context)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  /// Section Widget
  Widget _buildNewOrderGrid(BuildContext context) {

      return loginVM.dashboard.value.data != null ? Container(
        width: double.maxFinite,
        margin: EdgeInsets.all(6.0),
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisExtent: 133.v,
            crossAxisCount: 2,
            mainAxisSpacing: 18.h,
            crossAxisSpacing: 18.h,
          ),
          physics: ScrollPhysics(),
          itemCount: loginVM.dashboard.value.data!.length,
          itemBuilder: (context, index) {
            print(loginVM.dashboard
                .value.data![index].icon_name.toString());
            return InkWell(
                onTap: () {
                  if (loginVM.dashboard.value.data![index].item_id ==
                      'PRORDREQ') {
                    Navigator.pushNamed(context, RouteName.newOrderScreen);
                  } else if (loginVM.dashboard.value.data![index].item_id ==
                      'PRORDEQVW') {
                    Navigator.pushNamed(
                        context, RouteName.myOrdersAllTabContainerScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'PRORDPRCS') {
                    Navigator.pushNamed(
                        context, RouteName.orderInProcessScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'PRMYDNS') {
                    Navigator.pushNamed(context, RouteName.myDeliveryScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'PRTRCKMYDNAPI') {
                    Navigator.pushNamed(
                        context, RouteName.trackMyDeliveryScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'PRDNCUSTAPP') {
                    Navigator.pushNamed(
                        context, RouteName.deliveryNoteScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'THMYCSCTST') {
                    Navigator.pushNamed(
                        context, RouteName.cscTestResultScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'HRLEVREQVW') {
                    Navigator.pushNamed(
                        context, RouteName.myLeaveRequestTabContainerScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'HRLEVREQAPP') {
                    Navigator.pushNamed(
                        context, RouteName.leaveReqApproveScreen);
                  }

                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'HRPPREQAPP') {
                    Navigator.pushNamed(
                        context, RouteName.passportreqapprpage);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'HRPPREQVW') {
                    Navigator.pushNamed(
                        context, RouteName.mypassportreqtabContainerScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'GLAPP') {
                    Navigator.pushNamed(
                        context, RouteName.approvalReqScreen);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'FASFTDCSCAN') {
                    Navigator.pushNamed(
                        context, RouteName.safetydocumentpage);
                  }
                  else if (loginVM.dashboard.value.data![index].item_id ==
                      'FAASTCSCAN') {
                    Navigator.pushNamed(
                        context, RouteName.assetscanscreen);
                  }
                },
                child: Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.only(
                    left: 8.h,
                    top: 12.v,
                    bottom: 12.v,
                  ),
                  decoration: AppDecoration.outlineGray.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder10,
                      color: index == 0 ? appTheme.lightBlue50 : Colors.white
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 6.h),
                        child: Text(
                          loginVM.dashboard.value.data![index].item_name
                              .toString(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyLarge!.copyWith(
                            height: 1.13,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.v),
                      Padding(
                          padding: EdgeInsets.only(right: 10.h),
                          child: CustomImageView(
                            imagePath: 'assets/images/' + loginVM.dashboard
                                .value.data![index].icon_name.toString()+".png",
                            height: 50.v,
                            alignment: Alignment.centerRight,
                          ))
                    ],
                  ),
                )
            );
          },
        ),
      ) : CircularProgressIndicator();
  }
}
