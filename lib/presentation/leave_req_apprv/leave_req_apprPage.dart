import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_req_approve/levreqappr_view_model.dart';
import 'package:oxive/presentation/leave_req_apprv/widget/levreqappr_item_widget.dart';
import '../../core/app_export.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'package:get/get.dart';

class LeaveReqApprpage extends StatefulWidget {
  const LeaveReqApprpage({Key? key}) : super(key: key);

  @override
  LeaveReqApprpageState createState() => LeaveReqApprpageState();
}

class LeaveReqApprpageState extends State<LeaveReqApprpage>
    with AutomaticKeepAliveClientMixin<LeaveReqApprpage> {

  final levreqapprVM = Get.put(LevreqapprViewModel());

  @override
  void initState() {
    super.initState();
    levreqapprVM.getlevreqappr(context, false);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text('Leave Request Approval', style: TextStyle(color: Colors.black)),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.png'),
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24.h),
                    child: _buildContent(),
                  )
                ],
              ),
            )
          ],
        ),
      );
    });
  }

  Widget _buildContent() {
    if (levreqapprVM.loading.value) {
      return Center(
        child: CircularProgressIndicator(),
      );
    } else if (levreqapprVM.levreqappr.value.data == null || levreqapprVM.levreqappr.value.data!.isEmpty) {
      return Center(
        child: Text("NO DATA FOUND"),
      );
    } else {
      return _buildDeliveryNoteList(context);
    }
  }

  Widget _buildDeliveryNoteList(BuildContext context) {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) {
        return SizedBox(height: 15.v);
      },
      itemCount: levreqapprVM.levreqappr.value.data!.length,
      itemBuilder: (context, index) {
        final item = levreqapprVM.levreqappr.value.data![index];
        return LevreqapprItemWidget(
          emp_code: item.emp_code!,
          emp_name: item.emp_name!,
          leave_type: item.leave_type!,
          start_date: item.start_date!,
          end_date: item.end_date!,
          days: item.days!.toString(),
          remark: item.remarks!,
          doc_no: item.doc_no!,
        );
      },
    );
  }
}