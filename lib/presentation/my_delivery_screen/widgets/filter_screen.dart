import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:intl/intl.dart';
import 'package:oxive/controller/my_delivery/mydelivery_view_model.dart';
import 'package:oxive/controller/neworder/neworder_view_model.dart';
import 'package:oxive/core/app_export.dart';
import 'package:oxive/models/project/project_model.dart';
import 'package:oxive/widgets/custom_drop_down.dart';
import 'package:oxive/widgets/custom_outlined_button.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import 'package:get/get.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:shared_preferences/shared_preferences.dart';



class FilterScreen extends StatefulWidget {
  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final filterVM = Get.put(MydeliveryViewModel());
  final neworderVM = Get.put(NeworderViewModel());
  var usertype;
  void initState() {
    // TODO: implement initState
    super.initState();
    getuserinfo();
    filterVM.fromDateController.value.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    filterVM.toDateController.value.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
  }
  void getuserinfo() async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      usertype = sp.getString('type');
    });
  }

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return  Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('Filter Order'),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: Container(
          margin: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: 20.0,),
                _buildDate(context),
                SizedBox(height: 15.0,),
                _buildProjectSection(context),
                SizedBox(height: 15.0,),
                _buildApplyfilterSection(context),
              ],
            ),
          ),
        ),
      );
    });
  }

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
                      "From Date",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    DateTimePicker(
                      controller: filterVM.fromDateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select From Date';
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
                        hintText: 'Select date',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
                      onChanged: (value) {
                        setState(() {
                          filterVM.toDateController.value.text = '';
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
                      "To Date",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    DateTimePicker(
                      controller: filterVM.toDateController.value,
                      type: DateTimePickerType.date,
                      dateMask: 'dd-MMM-yyyy',
                      firstDate: filterVM.fromDateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(filterVM.fromDateController.value.text)
                          : DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: filterVM.fromDateController.value.text.isNotEmpty
                          ? DateFormat('yyyy-MM-dd').parse(filterVM.fromDateController.value.text)
                          : DateTime.now(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select To Date';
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
                        hintText: 'Select date',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Icon(Icons.calendar_today, size: 18.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                      ),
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

  Widget _buildProjectSection(BuildContext context) {
    if (usertype != 'CUSTOMER') {
      return SizedBox.shrink();
    }

    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 8.h),
        margin: EdgeInsets.only(top:10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Project",
              style: theme.textTheme.bodyMedium,
            ),
            SizedBox(
              width:  double.maxFinite,
              child: TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a Project';
                  }
                  return null;
                },
                onTap: (){
                  Get.to(SearchDialog(
                      onPop:(){
                        setState(() {
                          print(neworderVM.projectNameController.value.text);
                        });
                      }
                  ));
                },
                scrollPadding:
                EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                controller: neworderVM.projectNameController.value,
                autofocus: false,
                obscureText: false,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                maxLines:  1,
                decoration: InputDecoration(
                  hintText: "Eg project",
                  hintStyle: CustomTextStyles.bodyMediumGray500,

                  isDense: true,
                  fillColor: appTheme.whiteA700,
                  filled: true,
                  border:
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.h),
                    borderSide: BorderSide(
                      color: appTheme.gray40002,
                      width: 1,
                    ),
                  ),
                  enabledBorder:
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.h),
                    borderSide: BorderSide(
                      color: appTheme.gray40002,
                      width: 1,
                    ),
                  ),
                  focusedBorder:
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.h),
                    borderSide: BorderSide(
                      color: appTheme.gray40002,
                      width: 1,
                    ),
                  ),
                ),
                readOnly: true,
              ),
            )
          ],
        ),
      ),
    );
  }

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
                Navigator.of(context).pop();
                filterVM.getfiltermydelivery();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Processing Data')),
                );
              }
            },
            decoration: BoxDecoration(
                color: Color(0xff1c4584),
                borderRadius: BorderRadius.circular(18)
            ),
            text: "Apply Filter",
            margin: EdgeInsets.only(right: 4.h),
          ),
          SizedBox(height: 20.v),
        ],
      ),
    );
  }
}

class SearchDialog extends StatefulWidget {
  final VoidCallback onPop;
  SearchDialog({Key? key,required this.onPop});
  @override
  _SearchDialogState createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  String searchQuery = '';
  final neworderVM = Get.put(NeworderViewModel()) ;
  void initState() {
    // TODO: implement initState
    super.initState();
    neworderVM.getprojectdata();
  }

  @override
  Widget build(BuildContext context) {
    return  Obx(() {
      return Scaffold(
          appBar: AppBar(
            title: Text("Select Project"),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios), onPressed: () {
              Navigator.of(context).pop();
            },),
          ),
          body: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 20, left: 20, right: 20),
                child:
                CustomDropdown<Data>.search(
                  overlayHeight: 600,
                  decoration: CustomDropdownDecoration(
                    hintStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'bebas',
                    ),
                  ),
                  hintText: 'Select Project',
                  items:  neworderVM.projectdata.value.data,
                  excludeSelected: false,
                  onChanged: (value) {
                    neworderVM.projectNameController.value.text = value!.project_name!;
                    neworderVM.projectCodeController.value.text = value!.project_code!;
                    widget.onPop();
                    Navigator.of(context).pop();
                    //_refreshDatadropdown(value?.id);
                    //   log('changing value to: $value');
                  },
                ),
              )
            ],
          )
      );
    });
  }
}

