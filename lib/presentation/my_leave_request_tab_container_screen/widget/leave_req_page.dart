import 'package:flutter/material.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/core/app_export.dart';
import 'package:oxive/widgets/custom_outlined_button.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';



class LeaveReqPage extends StatefulWidget {
  String leave_type;

  LeaveReqPage({
    Key? key,
    required this.leave_type,
  }) : super(key: key);

  @override
  _LeaveReqPageState createState() => _LeaveReqPageState();
}

class _LeaveReqPageState extends State<LeaveReqPage> {
  final levreqVM = Get.put(LeaveReqViewModel());

  String leave_balance = '0';

  void initState() {
    // TODO: implement initState
    super.initState();
    levreqVM.getleavebalance();
  }

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Leave Request'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: Container(
        margin: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20.0,),
              _buildCustomerSection(context),
              SizedBox(height: 20.0,),
              _buildDate(context),
              SizedBox(height: 15.0,),
              _buildLeaveBalanceSection(context),
              SizedBox(height: 15.0,),
              _buildRemarksSection(context),
              SizedBox(height: 15.0,),
              _buildApplyfilterSection(context),
            ],
          ),
        ),
      ),
      )

    );
  }

  /// Leave Balance Section
  Widget _buildLeaveBalanceSection(BuildContext context) {
    return Obx(() {
      return Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Row(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.0,
                  backgroundColor: Colors.blue,
                  child: Text(
                    leave_balance,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                SizedBox(width: 8.0),
                Text(
                  "Day",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            Spacer(),
            Text(
              "Leave Balance: ",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 14.0,
              ),
            ),
            Text(
              '${levreqVM.leavebalance.value.data != null && levreqVM.leavebalance.value.data!.isNotEmpty
                  ? levreqVM.leavebalance.value.data![0].lev_blnce
                  : 0}',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 14.0,
              ),
            ),
          ],
        ),
      );
    });
  }

  /// Leave Type Section (Existing)
  Widget _buildCustomerSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Leave Type",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 6.0,),
          Text(
            widget.leave_type,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  /// Date Selection Section (Existing)
  Widget _buildDate(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Request",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: 6.0),
                    DateTimePicker(
                      controller: levreqVM.fromDateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please choose date';
                        }
                        return null;
                      },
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
                        hintText: 'From...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
                      onChanged: (value) {
                        setState(() {
                          levreqVM.toDateController.value.text = '';
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      " ",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: 6.0),
                    DateTimePicker(
                      controller: levreqVM.toDateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: levreqVM.fromDateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(levreqVM.fromDateController.value.text)
                          : DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: levreqVM.fromDateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(levreqVM.fromDateController.value.text)
                          : DateTime.now(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please choose date';
                        }
                        return null;
                      },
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
                        hintText: 'To...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
                      onChanged: (value) {
                        setState(() {
                          DateTime fromDate = DateFormat('yyyy-MM-dd').parse(levreqVM.fromDateController.value.text);
                          DateTime toDate = DateFormat('yyyy-MM-dd').parse(levreqVM.toDateController.value.text);

                          final diff = toDate.difference(fromDate).inDays + 1;
                          leave_balance = diff.toString();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  /// Reason Section (Existing)
  Widget _buildRemarksSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Reason",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 6.0,),
          CustomTextFormField(
            controller: levreqVM.enteryourRemarkController.value,
            textInputType: TextInputType.text,
            hintText: "Enter your remarks",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            textInputAction: TextInputAction.done,
            maxLines: 5,
            contentPadding: EdgeInsets.all(14.h),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter value';
              }
              return null;
            },
          )
        ],
      ),
    );
  }

  /// Submit Button Section (Existing)
  Widget _buildApplyfilterSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(
        left: 24.h,
        right: 20.h,
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        children: [
          CustomOutlinedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
              //  Navigator.of(context).pop();
                levreqVM.leavereqApi(context);
              }
            },
            decoration: BoxDecoration(
              color: Color(0xff1c4584),
              borderRadius: BorderRadius.circular(18),
            ),
            text: "Submit",
            margin: EdgeInsets.only(right: 4.h),
          ),
          SizedBox(height: 20.v),
        ],
      ),
    );
  }
}


