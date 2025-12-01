import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../sign_up_bottomsheet/sign_up_bottomsheet.dart';

class AppNavigationScreen extends StatelessWidget {
  const AppNavigationScreen({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: 375.h,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    decoration: AppDecoration.fillOnPrimaryContainer,
                    child: Column(
                      children: [
                        _buildScreenTitle(
                          context,
                          screenTitle: "Launcher",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.splashScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Landing One",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.landingOneScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Sign In",
                          onTapScreenTitle: () =>
                              onTapScreenTitle(context, RouteName.signInScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Sign Up - BottomSheet",
                          onTapScreenTitle: () => onTapBottomSheetTitle(
                              context, SignUpBottomsheet()),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Forgot Password",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.forgotPasswordScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Dashboard - Container",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.dashboardContainerScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "New Order",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.newOrderScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "My Orders -All - Tab Container",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.myOrdersAllTabContainerScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Order Detail",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.orderDetailScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Order in Process",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.orderInProcessScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Order in Process Delivery Note",
                          onTapScreenTitle: () => onTapScreenTitle(context,
                              RouteName.orderInProcessDeliveryNoteScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "My Delivery",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.myDeliveryScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Track My Delivery",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.trackMyDeliveryScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "Track My Delivery - Map",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.trackMyDeliveryScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "User Dashboard",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.userDashboardScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "My Orders -One",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.myOrdersOneScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "New Order-Two",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.newOrderTwoScreen),
                        ),
                        _buildScreenTitle(
                          context,
                          screenTitle: "New Order-Three",
                          onTapScreenTitle: () => onTapScreenTitle(
                              context, RouteName.newOrderThreeScreen),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ));
  }

  /// Section Widget
  Widget _buildAppNavigation(BuildContext context) {
    return Container(
      decoration: AppDecoration.fillOnPrimaryContainer,
      child: Column(
        children: [
          SizedBox(height: 10.v),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h),
            child: Text(
              "App Navigation",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: theme.colorScheme.errorContainer.withOpacity(1),
                fontSize: 20.fSize,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 10.v),
          Padding(
            padding: EdgeInsets.only(left: 20.h),
            child: Text(
              "Check your app's UI from the below demo screens of your app.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appTheme.blueGray400,
                fontSize: 16.fSize,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 5.v),
          Divider(
            height: 1.v,
            thickness: 1.v,
            color: theme.colorScheme.errorContainer.withOpacity(1),
          )
        ],
      ),
    );
  }

  /// Common click event for bottomsheet
  void onTapBottomSheetTitle(
    BuildContext context,
    Widget className,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return className;
      },
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  /// Common widget
  Widget _buildScreenTitle(
    BuildContext context, {
    required String screenTitle,
    Function? onTapScreenTitle,
  }) {
    return GestureDetector(
      onTap: () {
        onTapScreenTitle?.call();
      },
      child: Container(
        decoration: AppDecoration.fillOnPrimaryContainer,
        child: Column(
          children: [
            SizedBox(height: 10.v),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: Text(
                screenTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.errorContainer.withOpacity(1),
                  fontSize: 20.fSize,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 10.v),
            SizedBox(height: 5.v),
            Divider(
              height: 1.v,
              thickness: 1.v,
              color: appTheme.blueGray400,
            )
          ],
        ),
      ),
    );
  }

  /// Common click event
  void onTapScreenTitle(
    BuildContext context,
    String routeName,
  ) {
    Navigator.pushNamed(context, routeName);
  }
}
