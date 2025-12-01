import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/presentation/my_leave_request_page/widget/leavereq_item_widget.dart';
import '../../core/app_export.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import 'package:get/get.dart';

class MyLeaveRequestPage extends StatefulWidget {
  String type;

  MyLeaveRequestPage({Key? key,required this.type})
      : super(
    key: key,
  );

  @override
  MyLeaveRequestPageState createState() => MyLeaveRequestPageState();
}

class MyLeaveRequestPageState extends State<MyLeaveRequestPage>
    with AutomaticKeepAliveClientMixin<MyLeaveRequestPage> {
  final viewlistVM = Get.put(LeaveReqViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();
    viewlistVM.getleaverequest(widget.type);

  }
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  decoration: BoxDecoration(image: new DecorationImage(
                    image: ExactAssetImage('assets/images/background.png'),
                    fit: BoxFit.fitHeight,
                  ),),
                  height: MediaQuery
                      .of(context)
                      .size
                      .height,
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
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  /// Section Widget
  Widget _buildOrderDetails(BuildContext context) {
    return Expanded(
      child: viewlistVM.leaverequest.value.data != null ? ListView.separated(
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
            doc_no:viewlistVM.leaverequest.value.data![index].doc_no!,
            days: viewlistVM.leaverequest.value.data![index].days!.toString(),
            status: viewlistVM.leaverequest.value.data![index].status!,
            leave_type: viewlistVM.leaverequest.value.data![index].leave_type!,
            start_date: viewlistVM.leaverequest.value.data![index].start_date!,
            end_date: viewlistVM.leaverequest.value.data![index].end_date!,
          );
        },
      ):
      Center(
        child: CircularGradientSpinner(
          color: Colors.blue,
          size: 50,
          strokeWidth: 5,
        ),
      ),

    );
  }
}
