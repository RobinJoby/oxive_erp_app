import 'package:flutter/material.dart';
import 'package:oxive/controller/neworder/neworder_view_model.dart';
import 'package:oxive/presentation/my_order_details/my_order_details.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:oxive/routes/app_routes.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'dart:developer';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:intl/intl.dart';
import 'package:oxive/res/routes/routes_name.dart';

const List<String> _list = [
  'Approve',
  'Reject',
  'Re-confirm',
];

const List<String> _culist = [
  'CU-ACCEPTED',
  'CU-REJECTED',
];


class OrderdetailsItemWidget extends StatefulWidget {
  int tab_id;
  String order_number,customer_code, status, project_name, order_date, order_qty, reconfirm_remark, reconfirm_date;

  OrderdetailsItemWidget({
    Key? key,
    required this.tab_id,
    required this.order_number,
    required this.customer_code,
    required this.status,
    required this.project_name,
    required this.order_date,
    required this.order_qty,
    required this.reconfirm_remark,
    required this.reconfirm_date,
  }) : super(key: key);

  @override
  State<OrderdetailsItemWidget> createState() => _OrderdetailsItemWidgetState();
}

class _OrderdetailsItemWidgetState extends State<OrderdetailsItemWidget> {
  final approveVM = Get.put(NeworderViewModel());
  String? selectedValue;
  String? selectedconfirmValue;
  var type;

  @override
  void initState() {
    super.initState();
    getuserinfo();
  }

  void getuserinfo() async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      type = sp.getString('type');
    });
  }

  String formatDate(String dateStr) {
    DateTime date = DateTime.parse(dateStr);
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(MyOrderDetails(order_number: widget.order_number));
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: double.maxFinite,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Order ID: " + widget.order_number,
                      style: CustomTextStyles.bodyMediumGray500,
                    ),
                    Text(
                      widget.status,
                      style: CustomTextStyles.bodyMediumOnError,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.v),
              Text(
                widget.project_name,
                style: theme.textTheme.titleMedium,
              ),
              SizedBox(height: 10.v),
              widget.reconfirm_date != "" ?  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 130.h,
                    child: Text(
                      "Re-confirm date: " + formatDate(widget.reconfirm_date),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Container(
                    width: 150.h,
                    margin: EdgeInsets.only(left: 28.h),
                    child: Text(
                      "Re-confirm reason: " + widget.reconfirm_remark,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.0,)
                ],
              ) : Container(),
              SizedBox(
                width: double.maxFinite,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 104.h,
                      child: Text(
                        "Ordered On: \n" + formatDate(widget.order_date),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          height: 1.29,
                        ),
                      ),
                    ),
                    Container(
                      child: Text(
                        "Order Qty: \n" + widget.order_qty,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          height: 1.29,
                        ),
                      ),
                    ),
                    SizedBox(width: 30),
                    if (widget.status == "Pending" && type != 'CUSTOMER' && widget.tab_id != 0)
                      ElevatedButton(
                        onPressed: () {
                          showAlertDialog(context, widget.order_number,widget.customer_code);
                        },
                        child: Text(
                          'Update',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    if (widget.status == "Re-Confirm" && type == 'CUSTOMER' && widget.tab_id != 0)
                      ElevatedButton(
                        onPressed: () {
                          showReconfirmAlertDialog(context, widget.order_number);
                        },
                        child: Text(
                          'Update',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  ///ALERTBOX
  void showAlertDialog(BuildContext context, String orderNumber,String customer_code) {
    AlertDialog alert = AlertDialog(
      title: Text("Update Pending Order no: $orderNumber", style: TextStyle(fontSize: 18)),
      content: StatefulBuilder(
        builder: (context, setState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomDropdown<String>(
                hintText: 'Select value',
                items: _list,
                initialItem: selectedValue,
                excludeSelected: false,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                  log('SimpleDropdown onChanged value: $value');
                },
              ),
              SizedBox(height: 10.0,),

              if (selectedValue == 'Re-confirm') ...[
                Text(
                  "Re-confirmation Date",
                  style: theme.textTheme.bodyMedium,
                ),
                DateTimePicker(
                  type: DateTimePickerType.time,
                  controller: approveVM.ReconfirmDateController.value,
                  timeLabelText: "Select Time",
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.h),
                    hintText: "Select Time",
                    hintStyle: CustomTextStyles.bodyMediumGray500,
                    prefixIcon: Container(
                      margin: EdgeInsets.fromLTRB(12.h, 12.v, 2.h, 12.v),
                      child: CustomImageView(
                        imagePath: ImageConstant.imgClock,
                        height: 24.adaptSize,
                        width: 24.adaptSize,
                      ),
                    ),
                  ),
                  onChanged: (val) {
                    // Handle time changes if needed
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a valid start time';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.0,),
                Text(
                  'Enter Remark',
                  style: theme.textTheme.bodyMedium,
                ),
                CustomTextFormField(
                  controller: approveVM.ReconfirmReasonController.value,
                  hintText: 'Eg remark',
                  hintStyle: CustomTextStyles.bodyMediumGray500,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter value';
                    }
                    return null;
                  },
                ),
              ],
            ],
          );
        },
      ),
      actions: [
        ElevatedButton(
          child: Text("Cancel", style: TextStyle(color: Colors.white)),
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),
        ElevatedButton(
          child: Text("Confirm", style: TextStyle(color: Colors.white)),
          onPressed: () {
            if (selectedValue == 'Approve') {
              if(widget.tab_id == 0){
                approveVM.approveorderApi(context,orderNumber,customer_code,'ALL');
              }else{
                approveVM.approveorderApi(context,orderNumber,customer_code,'PENDING');
              }
             // approveVM.getmyorderdata('PENDING');
            } else if (selectedValue == 'Reject') {
              if(widget.tab_id == 0){
                approveVM.rejectorderApi(context,orderNumber,customer_code,'ALL');
              }else{
                approveVM.rejectorderApi(context,orderNumber,customer_code,'PENDING');
              }
            } else if (selectedValue == 'Re-confirm') {
              if(widget.tab_id == 0){
                approveVM.reconfirmorderApi(context,orderNumber,customer_code,'ALL');
              }else{
                approveVM.reconfirmorderApi(context,orderNumber,customer_code,'PENDING');
              }
            }
            print("testing");
          //  approveVM.getmyorderdata('PENDING');
          //  approveVM.getmyorderdata('ALL');
          //  approveVM.getmyorderdata('RE-CONFIRM');
          //  Get.toNamed(AppRoutes.myOrdersAllTabContainerScreen);
           // Get.toNamed(RouteName.myOrdersAllTabContainerScreen);
          //  Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }


  void showReconfirmAlertDialog(BuildContext context, String orderNumber) {
    AlertDialog alert = AlertDialog(
      title: Text("Update Order no: $orderNumber", style: TextStyle(fontSize: 18)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomDropdown<String>(
            hintText: 'Select value',
            items: _culist,
            initialItem: selectedconfirmValue,
            excludeSelected: false,
            onChanged: (value) {
              setState(() {
                selectedconfirmValue = value;
              });
              log('SimpleDropdown onChanged value: $value');
            },
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          child: Text("Cancel", style: TextStyle(color: Colors.white)),
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),

        ElevatedButton(
          child: Text("Confirm", style: TextStyle(color: Colors.white)),
          onPressed: () {
            if (selectedconfirmValue == 'CU-ACCEPTED') {
              if(widget.tab_id == 4){
                approveVM.reconfirmAcceptApi(context,orderNumber,'RE-CONFIRM');
              }
            } else if (selectedconfirmValue == 'CU-REJECTED') {
              if(widget.tab_id == 4){
                approveVM.reconfirmRejectApi(context,orderNumber,'RE-CONFIRM');
              }
            }
            // approveVM.getmyorderdata(context,false,'PENDING');
            // approveVM.getmyorderdata(context,false,'RE-CONFIRM');
            // Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

}
