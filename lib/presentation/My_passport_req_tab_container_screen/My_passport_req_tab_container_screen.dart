import 'package:flutter/material.dart';
import 'package:oxive/controller/passport_request/passport_req_view_model.dart';
import 'package:oxive/presentation/My_passport_req_tab_container_screen/widget/passport_req_page.dart';
import 'package:oxive/presentation/my_leave_request_page/widget/leavereq_item_widget.dart';
import 'package:oxive/presentation/my_leave_request_tab_container_screen/widget/leave_req_page.dart';
import 'package:oxive/presentation/my_passport_req_page/widget/passportreq_item_widget.dart';
import 'package:oxive/res/routes/routes_name.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';

class MyPassportReqTabContainerScreen extends StatefulWidget {
  const MyPassportReqTabContainerScreen({Key? key})
      : super(
    key: key,
  );

  @override
  MyPassportReqTabContainerScreenState createState() =>
      MyPassportReqTabContainerScreenState();
}

class MyPassportReqTabContainerScreenState
    extends State<MyPassportReqTabContainerScreen> with TickerProviderStateMixin {
  final viewlistVM = Get.put(PassportReqViewModel());
  GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  final neworderVM = Get.put(PassportReqViewModel());

  late TabController tabviewController;

  @override
  void initState() {
    super.initState();
    viewlistVM.getpassportrequest('PENDING');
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
        title: Text('My Passport Requests', style: TextStyle(color: Colors.black)),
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
                        viewlistVM.getpassportrequest('PENDING');
                      } else if (index == 1) {
                        viewlistVM.getpassportrequest('APPROVED');
                      } else if (index == 2) {
                        viewlistVM.getpassportrequest('REJECTED');
                      }

                      print(index);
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
                String requestType = viewlistVM.passportrequest.value.data != null && viewlistVM.passportrequest.value.data!.isNotEmpty
                    ? viewlistVM.passportrequest.value.data!.first.req_type ?? 'DefaultLeaveType'
                    : 'DefaultLeaveType';

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PassportReqPage(request_type: requestType)),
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
      child: viewlistVM.passportrequest.value.data != null
          ? ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: viewlistVM.passportrequest.value.data!.length,
        itemBuilder: (context, index) {
          return PassportreqItemWidget(
            doc_no: viewlistVM.passportrequest.value.data![index].doc_no!,
            days: viewlistVM.passportrequest.value.data![index].days!.toString(),
            status: viewlistVM.passportrequest.value.data![index].status!,
            request_type: viewlistVM.passportrequest.value.data![index].req_type!,
            start_date: viewlistVM.passportrequest.value.data![index].reqfrom_date!,
            end_date: viewlistVM.passportrequest.value.data![index].reqto_date!,
          );
        },
      )
          : Center(
        child: Text('NO DATA FOUND')
      ),
    );
  }

}
