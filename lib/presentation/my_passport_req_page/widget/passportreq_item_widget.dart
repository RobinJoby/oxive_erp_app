import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/controller/orderinprocess/orderinprocess_view_model.dart';
import 'package:oxive/controller/passport_request/passport_req_view_model.dart';
import 'package:oxive/presentation/order_in_process_delivery_note_screen/order_in_process_delivery_note_screen.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PassportreqItemWidget extends StatefulWidget {
  String doc_no, days, status, request_type, start_date, end_date;

  PassportreqItemWidget({
    Key? key,
    required this.doc_no,
    required this.days,
    required this.status,
    required this.request_type,
    required this.start_date,
    required this.end_date,
  }) : super(key: key);

  @override
  State<PassportreqItemWidget> createState() => _PassportreqItemWidgetState();
}

class _PassportreqItemWidgetState extends State<PassportreqItemWidget> {
  final OrderIProVM = Get.put(PassportReqViewModel());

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
        // Get.to(OrderInProcessDeliveryNoteScreen(order_id: widget.order_id));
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
            SizedBox(
              width: double.maxFinite,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Text(
                      "Requested ID:  " + widget.doc_no,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Container(
                    child: Text(
                      widget.status,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,color: Color(0xffF4B001),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 8.v),
            Divider(color: Colors.grey),
            SizedBox(height: 15.v),
            Text(
              "Request Type:",
                style: theme.textTheme.bodyMedium
            ),
            Text(
              widget.request_type,
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 10.0,),
            SizedBox(
              width: double.maxFinite,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Text(
                      "Requested Duration:\n" + widget.start_date + "  to  " + widget.end_date,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Container(
                    child: Text(
                      "In Days: \n" + widget.days,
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
            SizedBox(height: 4.v),
          ],
        ),
      ),
    );
  }
}
