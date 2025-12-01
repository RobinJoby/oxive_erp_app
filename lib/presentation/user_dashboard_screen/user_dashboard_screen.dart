import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/appbar_trailing_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../dashboard_page/dashboard_page.dart';
import 'widgets/userdashboardgrid_item_widget.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class UserDashboardScreen extends StatelessWidget {
  UserDashboardScreen({Key? key})
      : super(
          key: key,
        );

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Container(
          height: 754.v,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgEllipse94,
                height: 126.v,
                width: 156.h,
                alignment: Alignment.topLeft,
              ),
              CustomImageView(
                imagePath: ImageConstant.imgEllipse93,
                height: 454.v,
                width: 272.h,
                alignment: Alignment.bottomRight,
              ),
              CustomImageView(
                imagePath: ImageConstant.imgGroupOnprimary,
                height: 472.v,
                width: double.maxFinite,
                alignment: Alignment.bottomLeft,
                margin: EdgeInsets.only(left: 60.h),
              ),
              Container(
                margin: EdgeInsets.only(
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
                            "Welcome, John Doe",
                            style: CustomTextStyles.bodyLargeErrorContainer,
                          ),
                          SizedBox(height: 30.v),
                          _buildUserDashboardGrid(context)
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      height: 20.v,
      leadingWidth: 53.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgMenu,
        margin: EdgeInsets.only(
          left: 29.h,
          bottom: 4.v,
        ),
      ),
      title: Container(
        height: 20.730003.v,
        width: 74.h,
        margin: EdgeInsets.only(right: 151.h),
        decoration: AppDecoration.row3,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 36.h,
                right: 33.h,
              ),
              child: VerticalDivider(
                width: 4.h,
                thickness: 4.v,
                color: theme.colorScheme.errorContainer.withOpacity(1),
                endIndent: 6.h,
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgVector,
              height: 14.v,
              width: 16.h,
              margin: EdgeInsets.only(
                left: 42.h,
                right: 15.h,
                bottom: 6.v,
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgVector20x74,
              height: 20.v,
              alignment: Alignment.centerLeft,
            ),
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 27.h,
                  top: 14.v,
                  right: 18.h,
                ),
                child: Text(
                  "SOLUTIONS",
                  style: theme.textTheme.displayLarge,
                ),
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgGlobeOnprimarycontainer,
              height: 12.adaptSize,
              width: 12.adaptSize,
              margin: EdgeInsets.only(
                left: 2.h,
                right: 59.h,
                bottom: 8.v,
              ),
            )
          ],
        ),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(
            left: 60.h,
            bottom: 4.v,
          ),
          decoration: AppDecoration.row3,
          child: Row(
            children: [
              AppbarTrailingImage(
                imagePath: ImageConstant.imgUser,
                margin: EdgeInsets.only(bottom: 2.v),
              ),
              AppbarTrailingImage(
                imagePath: ImageConstant.imgNotificationIcon,
                margin: EdgeInsets.only(left: 125.h),
              )
            ],
          ),
        )
      ],
    );
  }

  /// Section Widget
  Widget _buildUserDashboardGrid(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 6.h),
      child: GridView.builder(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisExtent: 133.v,
          crossAxisCount: 2,
          mainAxisSpacing: 18.h,
          crossAxisSpacing: 18.h,
        ),
        physics: NeverScrollableScrollPhysics(),
        itemCount: 7,
        itemBuilder: (context, index) {
          return UserdashboardgridItemWidget();
        },
      ),
    );
  }

  /// Section Widget
  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(
      onChanged: (BottomBarEnum type) {
        Navigator.pushNamed(
            navigatorKey.currentContext!, getCurrentRoute(type));
      },
    );
  }

  ///Handling route based on bottom click actions
  String getCurrentRoute(BottomBarEnum type) {
    switch (type) {
      case BottomBarEnum.Home:
        return RouteName.dashboardContainerScreen;
      case BottomBarEnum.Addneworder:
        return "/";
      case BottomBarEnum.Profile:
        return "/";
      default:
        return "/";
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
