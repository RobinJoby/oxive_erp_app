

import 'package:get/get.dart';
import 'package:oxive/presentation/My_passport_req_tab_container_screen/My_passport_req_tab_container_screen.dart';
import 'package:oxive/presentation/approval_request/approval_req_screen.dart';
import 'package:oxive/presentation/assetscan/assetscan_screen.dart';
import 'package:oxive/presentation/csc_test_result_screen/csc_test_result_screen.dart';
import 'package:oxive/presentation/delivery_note_accept_form_screen/delivery_note_accept_form_screen.dart';
import 'package:oxive/presentation/delivery_note_screen/delivery_note_screen.dart';
import 'package:oxive/presentation/leave_req_apprv/leave_req_apprPage.dart';
import 'package:oxive/presentation/passport_req_apprv/passport_req_apprPage.dart';
import 'package:oxive/presentation/reset_password/reset_password.dart';
import 'package:oxive/presentation/safety_document/safety_document_page.dart';
import 'package:oxive/res/routes/routes_name.dart';

import '../../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../../presentation/dashboard_container_screen/dashboard_container_screen.dart';
import '../../presentation/forgot_password_screen/forgot_password_screen.dart';
import '../../presentation/landing_one_screen/landing_one_screen.dart';
import '../../presentation/launcher_screen/launcher_screen.dart';
import '../../presentation/my_delivery_screen/my_delivery_screen.dart';
import '../../presentation/my_leave_request_approval_screen/my_leave_request_approval_screen.dart';
import '../../presentation/my_leave_request_tab_container_screen/my_leave_request_tab_container_screen.dart';
import '../../presentation/my_orders_all_page/my_orders_all_page.dart';
import '../../presentation/my_orders_all_tab_container_screen/my_orders_all_tab_container_screen.dart';
import '../../presentation/my_orders_one_screen/my_orders_one_screen.dart';
import '../../presentation/new_order_screen/new_order_screen.dart';
import '../../presentation/new_order_three_screen/new_order_three_screen.dart';
import '../../presentation/new_order_two_screen/new_order_two_screen.dart';
import '../../presentation/order_detail_screen/order_detail_screen.dart';
import '../../presentation/order_in_process_delivery_note_screen/order_in_process_delivery_note_screen.dart';
import '../../presentation/order_in_process_screen/order_in_process_screen.dart';
import '../../presentation/sign_in_screen/sign_in_screen.dart';
import '../../presentation/track_my_delivery_map_screen/track_my_delivery_map_screen.dart';
import '../../presentation/track_my_delivery_screen/track_my_delivery_screen.dart';
import '../../presentation/user_dashboard_screen/user_dashboard_screen.dart';
import 'package:oxive/presentation/profile_page/profile_page.dart';
import 'package:oxive/presentation/my_account_details/my_account_details.dart';



class AppRoutes {

  static appRoutes() => [
    GetPage(
      name: RouteName.splashScreen,
      page: () => LauncherScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.landingOneScreen,
      page: () => LandingOneScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.signInScreen,
      page: () => SignInScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.forgotPasswordScreen,
      page: () => ForgotPasswordScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.leaveReqApproveScreen,
      page: () => LeaveReqApprpage() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.dashboardContainerScreen,
      page: () => DashboardContainerScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.newOrderScreen,
      page: () => NewOrderScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.myOrdersAllPage,
      page: () => MyOrdersAllPage() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.myOrdersAllTabContainerScreen,
      page: () => MyOrdersAllTabContainerScreen(nav:"other") ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.orderDetailScreen,
      page: () => OrderDetailScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.orderInProcessScreen,
      page: () => OrderInProcessScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    // GetPage(
    //   name: RouteName.orderInProcessDeliveryNoteScreen,
    //   page: () => OrderInProcessDeliveryNoteScreen() ,
    //   transitionDuration: Duration(milliseconds: 250),
    //   transition: Transition.leftToRightWithFade ,
    // ) ,
    GetPage(
      name: RouteName.myDeliveryScreen,
      page: () => MyDeliveryScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.myLeaveRequestTabContainerScreen,
      page: () => MyLeaveRequestTabContainerScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.trackMyDeliveryScreen,
      page: () => TrackMyDeliveryScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.trackMyDeliveryMapScreen,
      page: () => TrackMyDeliveryMapScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.userDashboardScreen,
      page: () => UserDashboardScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.myOrdersOneScreen,
      page: () => MyOrdersOneScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.newOrderTwoScreen,
      page: () => NewOrderTwoScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.newOrderThreeScreen,
      page: () => NewOrderThreeScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.appNavigationScreen,
      page: () => AppNavigationScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.initialRoute,
      page: () => LauncherScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.profilePage,
      page: () => ProfilePage() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.myAccount,
      page: () => AccountDetails() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.resetPassword,
      page: () => ResetPassword() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.deliveryNoteScreen,
      page: () => DeliveryNoteScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.deliveryNoteAcceptScreen,
      page: () => DeliveryNoteAcceptFormScreen(dn_number:'',project: '',finyearId: '') ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.cscTestResultScreen,
      page: () => CscTestResultScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,
    GetPage(
      name: RouteName.mypassportreqtabContainerScreen,
      page: () => MyPassportReqTabContainerScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.passportreqapprpage,
      page: () => PassportReqApprpage() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.safetydocumentpage,
      page: () => SafetyDocumentPage() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.assetscanscreen,
      page: () => AssetscanScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

    GetPage(
      name: RouteName.approvalReqScreen,
      page: () => ApprovalReqScreen() ,
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRightWithFade ,
    ) ,

  ];

}