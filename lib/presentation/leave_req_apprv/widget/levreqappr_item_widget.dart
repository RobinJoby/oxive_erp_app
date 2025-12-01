import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_req_approve/levreqappr_view_model.dart';
import 'package:oxive/controller/orderinprocess/orderinprocess_view_model.dart';
import 'package:oxive/presentation/my_leave_request_approval_screen/my_leave_request_approval_screen.dart';
import 'package:oxive/presentation/order_in_process_delivery_note_screen/order_in_process_delivery_note_screen.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LevreqapprItemWidget extends StatefulWidget {
  String emp_code, emp_name, leave_type, start_date, end_date, days,remark,doc_no;

  LevreqapprItemWidget({
    Key? key,
    required this.emp_code,
    required this.emp_name,
    required this.leave_type,
    required this.start_date,
    required this.end_date,
    required this.days,
    required this.remark,
    required this.doc_no
  }) : super(key: key);

  @override
  State<LevreqapprItemWidget> createState() => _LevreqapprItemWidgetState();
}

class _LevreqapprItemWidgetState extends State<LevreqapprItemWidget> {
  final levreqapprVM = Get.put(LevreqapprViewModel());

  @override
  void initState() {
    super.initState();
    getuserinfo();
  }

  void getuserinfo() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Get.to(MyLeaveRequestApprovalScreen());
        Get.to(MyLeaveRequestApprovalScreen(
          emp_code: widget.emp_name,
          leave_type: widget.leave_type,
          remark: widget.remark,
          req_id: widget.doc_no,
          days: widget.days,
          startdate: widget.start_date,
          enddate: widget.end_date
        ));
      },
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(
          horizontal: 16.h,
          vertical: 10.v,
        ),
        decoration: AppDecoration.outlineGray80028.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   "Order ID: " + widget.order_id,
            //   style: CustomTextStyles.bodyMediumGray500,
            // ),
            // SizedBox(height: 8.v),
            // Text(
            //   "Project: " + widget.project_name,
            //   style: theme.textTheme.titleMedium,
            // ),
            // SizedBox(height: 8.v),
            SizedBox(height: 10.v),
            SizedBox(
              width: double.maxFinite,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Text(
                     /* "Ordered On:\n" + */ widget.emp_code,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(right: 15.h),
                    child: Text(
                      "Employee Name: " + widget.emp_name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 10.v),
            Text(
             widget.leave_type,
             style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8.v),
            // SizedBox(height: 4.v),
            SizedBox(
              width: double.maxFinite,
              child: Row(
                children: [
                  SizedBox(
                    child: Text(
                      widget.start_date,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Text(
                    '  to  ',
                  ),
                  Container(
                    child: Text(
                      widget.end_date,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.0,),
                  Text(
                    '(${widget.days} days)',
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.v),
          ],
        ),
      ),
    );
  }
}
