import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/presentation/dashboard_page/dashboard_page.dart';
import 'package:oxive/presentation/my_leave_request_page/widget/leavereq_item_widget.dart';
import 'package:oxive/presentation/my_leave_request_tab_container_screen/widget/leave_req_page.dart';
import 'package:oxive/res/routes/routes_name.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';

class MyLeaveRequestTabContainerScreen extends StatefulWidget {
  const MyLeaveRequestTabContainerScreen({Key? key})
      : super(
    key: key,
  );

  @override
  MyLeaveRequestTabContainerScreenState createState() =>
      MyLeaveRequestTabContainerScreenState();
}

class MyLeaveRequestTabContainerScreenState
    extends State<MyLeaveRequestTabContainerScreen> with TickerProviderStateMixin {
  final viewlistVM = Get.put(LeaveReqViewModel());
  GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  final neworderVM = Get.put(LeaveReqViewModel());

  late TabController tabviewController;

  @override
  void initState() {
    super.initState();
    viewlistVM.getleaverequest('PENDING');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text('My Leave Requests', style: TextStyle(color: Colors.black)),
      ),
      body: Stack(
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Column(
              children: [
                Expanded(
                  child: ContainedTabBarView(
                    tabs: [
                      Text('Pending'),
                      Text('Approved'),
                      Text('Rejected'),
                    ],
                    views: [
                      Obx(() {
                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: ExactAssetImage('assets/images/background.png'),
                                    fit: BoxFit.fitHeight,
                                  ),
                                ),
                                height: MediaQuery.of(context).size.height,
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
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      Obx(() {
                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: ExactAssetImage('assets/images/background.png'),
                                    fit: BoxFit.fitHeight,
                                  ),
                                ),
                                height: MediaQuery.of(context).size.height,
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
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      Obx(() {
                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: ExactAssetImage('assets/images/background.png'),
                                    fit: BoxFit.fitHeight,
                                  ),
                                ),
                                height: MediaQuery.of(context).size.height,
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
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                    onChange: (index) {
                      if (index == 0) {
                        viewlistVM.getleaverequest('PENDING');
                      } else if (index == 1) {
                        viewlistVM.getleaverequest('APPROVED');
                      } else if (index == 2) {
                        viewlistVM.getleaverequest('REJECTED');
                      }

                    },
                  ),
                )
              ],
            ),
          ),

          Positioned(
            bottom: 20.h,
            right: 20.h,
            child: FloatingActionButton(
              shape: CircleBorder(),
              onPressed: () {
                String leaveType = viewlistVM.leaverequest.value.data != null && viewlistVM.leaverequest.value.data!.isNotEmpty
                    ? viewlistVM.leaverequest.value.data!.first.leave_type ?? 'DefaultLeaveType'
                    : 'DefaultLeaveType';

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LeaveReqPage(leave_type: leaveType),
                  ),
                );
              },
              child: Icon(Icons.add),
              backgroundColor: Color(0xFF00B860),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetails(BuildContext context) {
    return Expanded(
      child: viewlistVM.leaverequest.value.data == null || viewlistVM.leaverequest.value.data!.isEmpty
          ? Center(
        child: Text(
          "No data found",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      )
          : ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: viewlistVM.leaverequest.value.data!.length,
        itemBuilder: (context, index) {
          return LeavereqItemWidget(
            doc_no: viewlistVM.leaverequest.value.data![index].doc_no!,
            days: viewlistVM.leaverequest.value.data![index].days!.toString(),
            status: viewlistVM.leaverequest.value.data![index].status!,
            leave_type: viewlistVM.leaverequest.value.data![index].leave_type!,
            start_date: viewlistVM.leaverequest.value.data![index].start_date!,
            end_date: viewlistVM.leaverequest.value.data![index].end_date!,
          );
        },
      ),
    );
  }


}
