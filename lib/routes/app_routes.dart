import 'package:flutter/material.dart';
import '../core/app_export.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../presentation/dashboard_container_screen/dashboard_container_screen.dart';
import '../presentation/forgot_password_screen/forgot_password_screen.dart';
import '../presentation/landing_one_screen/landing_one_screen.dart';
import '../presentation/launcher_screen/launcher_screen.dart';
import '../presentation/my_delivery_screen/my_delivery_screen.dart';
import '../presentation/my_orders_all_page/my_orders_all_page.dart';
import '../presentation/my_orders_all_tab_container_screen/my_orders_all_tab_container_screen.dart';
import '../presentation/my_orders_one_screen/my_orders_one_screen.dart';
import '../presentation/new_order_screen/new_order_screen.dart';
import '../presentation/new_order_three_screen/new_order_three_screen.dart';
import '../presentation/new_order_two_screen/new_order_two_screen.dart';
import '../presentation/order_detail_screen/order_detail_screen.dart';
import '../presentation/order_in_process_delivery_note_screen/order_in_process_delivery_note_screen.dart';
import '../presentation/order_in_process_screen/order_in_process_screen.dart';
import '../presentation/sign_in_screen/sign_in_screen.dart';
import '../presentation/track_my_delivery_map_screen/track_my_delivery_map_screen.dart';
import '../presentation/track_my_delivery_screen/track_my_delivery_screen.dart';
import '../presentation/user_dashboard_screen/user_dashboard_screen.dart';
import '../presentation/my_leave_request_tab_container_screen/my_leave_request_tab_container_screen.dart';
import '../presentation/my_leave_request_approval_screen/my_leave_request_approval_screen.dart';

// ignore_for_file: must_be_immutable
class AppRoutes {
  static const String launcherScreen = '/launcher_screen';

  static const String landingOneScreen = '/landing_one_screen';

  static const String signInScreen = '/sign_in_screen';

  static const String forgotPasswordScreen = '/forgot_password_screen';

  static const String myLeaveRequestApprovalScreen = '/my_leave_request_approval_screen';

  static const String dashboardContainerScreen = '/dashboard_container_screen';

  static const String dashboardPage = '/dashboard_page';

  static const String newOrderScreen = '/new_order_screen';

  static const String myOrdersAllPage = '/my_orders_all_page';

  static const String myOrdersAllTabContainerScreen =
      '/my_orders_all_tab_container_screen';

  static const String myOrdersPendingPage = '/my_orders_pending_page';

  static const String orderDetailScreen = '/order_detail_screen';

  static const String orderInProcessScreen = '/order_in_process_screen';

  static const String orderInProcessDeliveryNoteScreen =
      '/order_in_process_delivery_note_screen';

  static const String myDeliveryScreen = '/my_delivery_screen';

  static const String myLeaveRequestTabContainerScreen = '/my_leave_request_tab_container_screen';

  static const String trackMyDeliveryScreen = '/track_my_delivery_screen';

  static const String trackMyDeliveryMapScreen =
      '/track_my_delivery_map_screen';

  static const String userDashboardScreen = '/user_dashboard_screen';

  static const String myOrdersOneScreen = '/my_orders_one_screen';

  static const String newOrderTwoScreen = '/new_order_two_screen';

  static const String newOrderThreeScreen = '/new_order_three_screen';

  static const String appNavigationScreen = '/app_navigation_screen';

  static const String initialRoute = '/initialRoute';

  static Map<String, WidgetBuilder> routes = {
    launcherScreen: (context) => LauncherScreen(),
    landingOneScreen: (context) => LandingOneScreen(),
    myLeaveRequestTabContainerScreen: (context) => MyLeaveRequestTabContainerScreen(),
    // myLeaveRequestApprovalScreen: (context) => MyLeaveRequestApprovalScreen(),
    signInScreen: (context) => SignInScreen(),
    forgotPasswordScreen: (context) => ForgotPasswordScreen(),
    dashboardContainerScreen: (context) => DashboardContainerScreen(),
    newOrderScreen: (context) => NewOrderScreen(),
    myOrdersAllPage: (context) => MyOrdersAllPage(),
    myOrdersAllTabContainerScreen: (context) => MyOrdersAllTabContainerScreen(nav: 'other',),
    orderDetailScreen: (context) => OrderDetailScreen(),
    orderInProcessScreen: (context) => OrderInProcessScreen(),
    orderInProcessDeliveryNoteScreen: (context) =>
        OrderInProcessDeliveryNoteScreen(order_id: '',),
    myDeliveryScreen: (context) => MyDeliveryScreen(),
    trackMyDeliveryScreen: (context) => TrackMyDeliveryScreen(),
    trackMyDeliveryMapScreen: (context) => TrackMyDeliveryMapScreen(),
    userDashboardScreen: (context) => UserDashboardScreen(),
    myOrdersOneScreen: (context) => MyOrdersOneScreen(),
    newOrderTwoScreen: (context) => NewOrderTwoScreen(),
    newOrderThreeScreen: (context) => NewOrderThreeScreen(),
    appNavigationScreen: (context) => AppNavigationScreen(),
    initialRoute: (context) => LauncherScreen()
  };
}
