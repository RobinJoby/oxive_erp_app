import 'package:flutter/material.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:intl/intl.dart';
import 'package:oxive/controller/leave_req_approve/levreqappr_view_model.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/core/app_export.dart';
import 'package:oxive/widgets/custom_outlined_button.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import 'package:get/get.dart';



class MyLeaveRequestApprovalScreen extends StatefulWidget {
  String emp_code,leave_type,remark,req_id,days,startdate,enddate;


  MyLeaveRequestApprovalScreen({
    Key? key,
    required this.emp_code,
    required this.leave_type,
    required this.remark,
    required this.req_id,
    required this.days,
    required this.startdate,
    required this.enddate,
  })
      : super(key: key);

  @override
  _MyLeaveRequestApprovalScreenState createState() => _MyLeaveRequestApprovalScreenState();
}

class _MyLeaveRequestApprovalScreenState extends State<MyLeaveRequestApprovalScreen> {
  final levreqapprVM = Get.put(LevreqapprViewModel());

  @override
  void initState() {
    super.initState();

    var split_date = widget.startdate.split('-');

    var capital_month = split_date[1].capitalize;

    var start_date = split_date[0]+'-'+capital_month!+'-'+split_date[2];

    DateTime parsedStartDate = DateFormat('dd-MMM-yyyy').parse(start_date);


    var split_date_end = widget.enddate.split('-');

    var capital_month_end = split_date_end[1].capitalize;

    var end_date = split_date_end[0]+'-'+capital_month_end!+'-'+split_date_end[2];

    DateTime parsedEndDate = DateFormat('dd-MMM-yyyy').parse(end_date);


    levreqapprVM.apprvStartdateController.value.text = parsedStartDate.toString();
    levreqapprVM.apprvEnddateController.value.text = parsedEndDate.toString();
  }

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.emp_code),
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
                Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.symmetric(horizontal: 8.h),
                  child: Row(
                    children: [
                      Text('Request ID: ',style: Theme.of(context).textTheme.bodyMedium,),
                      Text(widget.req_id),
                    ],
                  ),
                ),

                SizedBox(height: 20.0,),
                _buildCustomerSection(context),
                SizedBox(height: 20.0,),
                _buildReqDate(context),
                SizedBox(height: 20.0,),
                _buildApprvDate(context),
                SizedBox(height: 15.0,),
                _buildLeaveBalanceSection(context),
                SizedBox(height: 15.0,),
                _buildRemarksSection(context),
                SizedBox(height: 15.0,),
                _buildButtons(context),
              ],
            ),
          ),
        ),
      ),

    );
  }

  /// Leave Balance Section
  Widget _buildLeaveBalanceSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      // margin: EdgeInsets.only(
      //   left: 24.h,
      //   right: 20.h,
      // ),
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child:
      Row(
        children: [
          CircleAvatar(
            radius: 20.0,
            backgroundColor: Colors.blue,
            child: Text(
              widget.days,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
            ),
          ),
          SizedBox(width: 8.0),
          Text(
            "days",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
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
            "Leave Type: ",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 4.0,),
          Text(widget.leave_type),
          SizedBox(height: 15.0,),
          Text('In days: ',style: Theme.of(context).textTheme.bodyMedium,),
          SizedBox(height: 4.0,),
          Text(widget.days),
          SizedBox(height: 15.0,),
          Text('Leave Request Remarks: ',style: Theme.of(context).textTheme.bodyMedium,),
          SizedBox(height: 4.0,),
          Text(widget.remark),
        ],
      ),
    );
  }

  /// Date Selection Section (Existing)
  Widget _buildReqDate(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Request: '),
          SizedBox(height: 8.0),
          Row(
            children: [
              Container(
                height: 50,
                width: 150,
                padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 18.0,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8.0),
                    Text(
                      widget.startdate,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.0,),
              Container(
                height: 50,
                width: 150,
                padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 18.0,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8.0),
                    Text(
                      widget.enddate,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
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


  Widget _buildApprvDate(BuildContext context) {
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
                      "Approve",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: 6.0,),
                    DateTimePicker(
                      controller: levreqapprVM.apprvStartdateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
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
                        hintText: widget.startdate,
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select date';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          levreqapprVM.apprvEnddateController.value.text = '';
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
                    SizedBox(height: 6.0,),
                    DateTimePicker(
                      controller: levreqapprVM.apprvEnddateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: levreqapprVM.apprvStartdateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(levreqapprVM.apprvStartdateController.value.text)
                          : DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: levreqapprVM.apprvStartdateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(levreqapprVM.apprvStartdateController.value.text)
                          : DateTime.now(),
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
                        hintText: widget.enddate,
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select date';
                        }
                        return null;
                      },
                      onChanged: (value) {},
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
            controller: levreqapprVM.enteryourRemarkController.value,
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
  Widget _buildButtons(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  levreqapprVM.leavereqapprApi(context,widget.req_id);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                "Approve",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                Navigator.of(context).pop();
                levreqapprVM.leavereqrejectApi(context,widget.req_id);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                "Reject",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


