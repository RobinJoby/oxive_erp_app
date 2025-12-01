import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:oxive/res/routes/routes_name.dart';
import '../../controller/neworder/neworder_view_model.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_switch.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:oxive/models/project/projectproduct_model.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:art_sweetalert/art_sweetalert.dart';


class NewOrderScreen extends StatefulWidget {
  NewOrderScreen({Key? key})
      : super(
    key: key,
  );


  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {

  final neworderVM = Get.put(NeworderViewModel()) ;
  var username;
  void initState() {
    // TODO: implement initState
    super.initState();
    neworderVM.getprojectdata();
    getuserinfo();
    final DateTime now = DateTime.now();
    final DateFormat formatter = DateFormat('dd-MMM-yyyy');
    final String formatted = formatter.format(now);
    neworderVM.entrydateInputController.value.text = formatted;
  }
  void getuserinfo() async{
    SharedPreferences sp = await SharedPreferences.getInstance();

    setState(() {
      username = sp.getString('cus_name');
      neworderVM.egjemsvalueoneController.value.text = username;
    });
  }
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return  Obx(() {  return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text('New Order', style: TextStyle(color: Colors.black)),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(

                  child:Column(
                    children: [
                      _buildEntryDate(context),
                      SizedBox(height: 14.v),
                      _buildCustomerSection(context),
                      SizedBox(height: 14.v),
                      _buildProjectSection(context),
                      SizedBox(height: 14.v),
                      _buildProjectDetailsSection(context),
                      SizedBox(height: 6.v),
                      _buildDryMixSection(context),
                      SizedBox(height: 16.v),
                      _buildDate(context),
                      SizedBox(height: 14.v),
                      _buildStartTimeSection(context),
                      SizedBox(height: 14.v),
                      _buildStructureCastSection(context),
                      SizedBox(height: 14.v),
                      _buildFloorCastSection(context),
                      SizedBox(height: 18.v),
                      _buildMunicipalityApprovalSection(context),
                      SizedBox(height: 14.v),
                      _buildMaxQtySection(context),
                      SizedBox(height: 14.v),
                      _buildIntervalTrucksSection(context),
                      SizedBox(height: 14.v),
                      _buildHourlyQtySection(context),
                      SizedBox(height: 18.v),
                      _buildRoadAccessSection(context),
                      SizedBox(height: 14.v),
                      _buildRemarksSection(context),
                      SizedBox(height: 18.v),
                      _buildSubmitOrderSection(context)
                    ],
                  ),
                ),

              ),
            )
          ],
        ),
      ),
    );});
  }


  Widget _buildEntryDate(BuildContext context) {
    return
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Entry Date",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.entrydateInputController.value,
              hintText: "Eg. Jems",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
                child: Icon(Icons.calendar_today, size: 18.0),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
            )
            // Using DateTimePicker directly
          ],
        ),
      );
  }
  /// Section Widget
  Widget _buildCustomerSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            readonly: true,
            controller: neworderVM.egjemsvalueoneController.value,
            hintText: "Eg. Jems",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            prefix: Container(
              margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
              child: CustomImageView(
                imagePath: ImageConstant.imgLockGray700,
                height: 18.adaptSize,
                width: 18.adaptSize,
              ),
            ),
            prefixConstraints: BoxConstraints(
              maxHeight: 48.v,
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Project",
            style: theme.textTheme.bodyMedium,
          ),
          neworderVM.projectdata.value.data != null ?
          DropdownButtonFormField2<String>(
            isExpanded: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade400,
                  )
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
            ),
            hint: const Text(
              'Select Your Project',
              style: TextStyle(fontSize: 14),
            ),
            items: neworderVM.projectdata.value.data!
                .map((item) => DropdownMenuItem<String>(
              value: item.project_code.toString()+"-"+item.enquiry_num.toString(),
              child: Text(
                item.project_name.toString(),
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ))
                .toList(),
            onChanged: (value) {

              var split_value =  value!.split('-');
              neworderVM.projectCodeController.value.text = split_value[0].toString();
              neworderVM.contractNoController.value.text = split_value[1].toString();
              neworderVM.getprojectmoredata(value.toString());
            },
            onSaved: (value) {
              var split_value =  value!.split('-');
              neworderVM.projectCodeController.value.text = split_value[0].toString();
              neworderVM.contractNoController.value.text = split_value[1].toString();
              neworderVM.getprojectmoredata(value.toString());
            },
            buttonStyleData: const ButtonStyleData(
              padding: EdgeInsets.only(right: 8),
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(
                Icons.arrow_drop_down,
                color: Colors.black45,
              ),
              iconSize: 24,
            ),
            dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            menuItemStyleData: const MenuItemStyleData(
              padding: EdgeInsets.symmetric(horizontal: 16),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a project';
              }
              return null; // Return null if the field is valid
            },
          ) : CircularProgressIndicator(),
        ],
      ),
    );
  }


  /// Section Widget
  Widget _buildProjectLocationSection(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Project Location",
              style: theme.textTheme.bodyMedium,
            ),
            neworderVM.projectmoredata.value.location != null ?

            CustomTextFormField(
              readonly: true,
              controller: neworderVM.locationController.value,
              hintText: "Eg. Project Location",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
            )
                :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.locationController.value,
              hintText: "Eg. Project Location",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget

  Widget _buildNearbyBranchSection(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 14.v),
            Text(
              "Near By Branch",
              style: theme.textTheme.bodyMedium,
            ),
            neworderVM.projectmoredata.value.location != null ?
            DropdownButtonFormField2<String>(

              isExpanded: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: Colors.grey.shade400,
                    )
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade400, // Set enabled border color
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade400, // Set focused border color
                  ),
                ),
              ),
              hint: const Text(
                'Select Your Near By Branch',
                style: TextStyle(fontSize: 14),
              ),
              items: neworderVM.projectmoredata.value.location!
                  .map((item) => DropdownMenuItem<String>(
                value: item.code.toString(),
                child: Text(
                  item.name.toString(),
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ))
                  .toList(),
              onChanged: (value) {
                //Do something when selected item is changed.
                neworderVM.stationCodeController.value.text = value.toString();
              },
              onSaved: (value) {
                neworderVM.stationCodeController.value.text = value.toString();
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a value';
                }
                return null;
              },
              buttonStyleData: const ButtonStyleData(
                padding: EdgeInsets.only(right: 8),
              ),
              iconStyleData: const IconStyleData(
                icon: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.black45,
                ),
                iconSize: 24,
              ),
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              menuItemStyleData: const MenuItemStyleData(
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
            ) :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.stationCodeController.value,
              hintText: "Eg. Near By Branch",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select Branch';
                }
                return null; // Return null if the field is valid
              },
            )
          ],
        ),
      ),
    );
  }


  /// Section Widget

  Widget _buildProductNameSection(BuildContext context) {

    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        margin: EdgeInsets.only(top:10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Product Name",
              style: theme.textTheme.bodyMedium,
            ),
            neworderVM.projectproduct.value.cncr != null ?



            SizedBox(
              width:  double.maxFinite,
              child: TextFormField(
                onTap: (){
                  Get.to(SearchDialog(
                      onPop:(){
                        setState(() {
                          print(neworderVM.productNameController.value.text);
                        });
                      }
                  ));
                },
                scrollPadding:
                EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                controller: neworderVM.productNameController.value,
                autofocus: false,
                obscureText: false,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                maxLines:  1,
                decoration: InputDecoration(
                  hintText: "Eg Concrete",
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
                validator:  (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a product';
                  }
                  return null;
                },
                readOnly: true,
              ),
            )


                :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.productNameController.value,
              hintText: "Eg Concrete",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select a product';
                }
                return null;
              },
            )
          ],
        ),
      ),
    );
  }



  /// Section Widget

  Widget _buildProductCodeSection(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(top:10,bottom: 15.v),
        padding: EdgeInsets.symmetric(horizontal: 35.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Product Code",
              style: theme.textTheme.bodyMedium,
            ),

            CustomTextFormField(
              readonly: true,
              controller: neworderVM.productCodeController.value,
              hintText: "Eg Product Code",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  // imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select a product';
                }
                return null;
              },
            )
          ],
        ),
      ),
    );
  }

  // Widget _buildProductCodeSection(BuildContext context) {
  //   return Container(
  //     width: double.maxFinite,
  //     padding: EdgeInsets.symmetric(horizontal: 32.h),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           "Product Code",
  //           style: theme.textTheme.bodyMedium,
  //         ),
  //         CustomTextFormField(
  //           controller: neworderVM.rewindController.value,
  //           hintText: "Eg. Product Code",
  //           hintStyle: CustomTextStyles.bodyMediumGray500,
  //           prefix: Container(
  //             margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
  //             child: CustomImageView(
  //               imagePath: ImageConstant.imgRewind,
  //               height: 24.adaptSize,
  //               width: 24.adaptSize,
  //             ),
  //           ),
  //           prefixConstraints: BoxConstraints(
  //             maxHeight: 48.v,
  //           ),
  //         )
  //       ],
  //     ),
  //   );
  // }

  /// Section Widget
  Widget _buildProductRemarksSection(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(bottom: 15.v),
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Product Remarks",
              style: theme.textTheme.bodyMedium,
            ),
            CustomTextFormField(
              controller: neworderVM.yourremarksvaluController.value,
              hintText: "Your Remarks",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter remark';
                }
                return null; // Return null if the field is valid
              },
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildOrderQuantitySection(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(bottom: 15.v),
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Order Quantity",
              style: theme.textTheme.bodyMedium,
            ),
            CustomTextFormField(
              controller: neworderVM.enterquantityvaController.value,
              textInputType: TextInputType.number,
              hintText: "Enter Quantity",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter value';
                }
                return null;
              },
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}')),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildCubeMouldsSection(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(bottom: 30.v),
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "No: of Cube Moulds Required",
              style: theme.textTheme.bodyMedium,
            ),
            CustomTextFormField(
              controller: neworderVM.enterthecountController.value,
              textInputType: TextInputType.number,
              hintText: "Enter the Count",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter value';
                }
                return null;
              },
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectDetailsSection(BuildContext context) {

    return Container(
      width: double.maxFinite,
      child: Column(
        // alignment: Alignment.center,
        children: [

          _buildProjectLocationSection(context),
          _buildNearbyBranchSection(context),
          _buildProductNameSection(context),
          _buildProductCodeSection(context),
          _buildProductRemarksSection(context),
          _buildOrderQuantitySection(context),
          _buildCubeMouldsSection(context),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(
                left: 24.h,
                right: 20.h,
              ),
              padding: EdgeInsets.symmetric(horizontal: 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Technician Required",
                          style: theme.textTheme.bodyMedium,
                        ),
                        CustomSwitch(
                          margin: EdgeInsets.only(right: 4.h),
                          value: neworderVM.isSelectedSwitch.value,
                          onChange: (value) {
                            setState(() {
                              neworderVM.isSelectedSwitch.value = value;
                            });
                          },
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildDryMixSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(
        left: 24.h,
        right: 20.h,
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        children: [
          SizedBox(height: 14.v),
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Dry Mix",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch1.value,
                  onChange: (value) {
                    setState(() {
                      neworderVM.isSelectedSwitch1.value = value;
                    });
                  },
                )
              ],
            ),
          ),
          SizedBox(height: 18.v),
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "With Temperature",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch2.value,
                  onChange: (value) {
                    print(value);
                    setState(() {
                      neworderVM.isSelectedSwitch2.value = value;
                      neworderVM.temperatureCodeController.value.text = '' ;
                    });
                  },
                )
              ],
            ),
          ),

          SizedBox(height: 30.v),
          neworderVM.isSelectedSwitch2 == true ?
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Temperature Code",
                style: theme.textTheme.bodyMedium,
              ),
              neworderVM.temperatureCode.value.temperature != null ?
              DropdownButtonFormField2<String>(
                isExpanded: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                      )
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
                ),
                hint: const Text(
                  'Select Temperature code ',
                  style: TextStyle(fontSize: 14),
                ),
                items: neworderVM.temperatureCode.value.temperature!
                    .map((item) => DropdownMenuItem<String>(
                  value: item.product_code_temp.toString()+"-"+item.enquiry_num.toString(),
                  child: Text(
                    item.product_des.toString(),
                    style: const TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ))
                    .toList(),
                onChanged: (value) {
                  var split_value =  value!.split('-');
                  neworderVM.temperatureCodeController.value.text = split_value[0].toString();
                },
                onSaved: (value) {
                  var split_value =  value!.split('-');
                  neworderVM.temperatureCodeController.value.text = split_value[0].toString();
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select value';
                  }
                  return null;
                },
                buttonStyleData: const ButtonStyleData(
                  padding: EdgeInsets.only(right: 8),
                ),
                iconStyleData: const IconStyleData(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: Colors.black45,
                  ),
                  iconSize: 24,
                ),
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                menuItemStyleData: const MenuItemStyleData(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                ),
              ):
              CustomTextFormField(
                readonly: true,
                controller: neworderVM.temperatureCodeController.value,
                hintText: "Eg. temperature code",
                hintStyle: CustomTextStyles.bodyMediumGray500,
                prefix: Container(
                  margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgRewind,
                    height: 24.adaptSize,
                    width: 24.adaptSize,
                  ),
                ),
                prefixConstraints: BoxConstraints(
                  maxHeight: 48.v,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select value';
                  }
                  return null; // Return null if the field is valid
                },
              )
            ],
          ) : Container()
        ],
      ),
    );
  }

  /// Section Widget



  Widget _buildDate(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 26.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Supply Requested Date",
            style: theme.textTheme.bodyMedium,
          ),
          DateTimePicker(
            type: DateTimePickerType.date,
            dateMask: 'dd-MMM-yyyy',
            controller: neworderVM.supplydateInputController.value,
            firstDate: DateTime.now(),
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
                  color: Colors.grey.shade400, // Set enabled border color
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(
                  color: Colors.grey.shade400, // Focused border color
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              hintText: 'select date',
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Icon(Icons.calendar_today, size: 18.0),
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
            ),
            onChanged: (value) {
              // Optionally handle changes here
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a valid date';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  /// Section Widget

  Widget _buildStartTimeSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Requested Start Time",
            style: theme.textTheme.bodyMedium,
          ),
          DateTimePicker(
            type: DateTimePickerType.time,
            controller: neworderVM.timeController.value,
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
                  color: Colors.grey.shade400, // Set enabled border color
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(
                  color: Colors.grey.shade400, // Focused border color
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
        ],
      ),
    );
  }

  /// Section Widget

  Widget _buildStructureCastSection(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Structure to be casted",
              style: theme.textTheme.bodyMedium,
            ),
            neworderVM.structurevalue.value.element_type != null ?

            Column(
              children: [

                SizedBox(
                  width:  double.maxFinite,
                  child: TextFormField(
                    onTap: (){
                      Get.to(SearchStructure(
                          onPop:(){
                            setState(() {
                              print(neworderVM.stuctrevalueController.value);
                            });
                          }
                      ));
                    },
                    scrollPadding:
                    EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                    controller: neworderVM.stuctrevalueController.value,
                    autofocus: false,
                    obscureText: false,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    maxLines:  1,
                    decoration: InputDecoration(
                      hintText: "Eg. Structure",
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
                    validator:  (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a Structure';
                      }
                      return null;
                    },
                    readOnly: true,
                  ),
                ),

              ],
            )       :

            CustomTextFormField(
              readonly: true,
              controller: neworderVM.stuctrevalueController.value,
              hintText: "Eg. Structure",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select Structure';
                }
                return null;
              },
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget

  Widget _buildFloorCastSection(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Floor to Cast",
              style: theme.textTheme.bodyMedium,
            ),
            neworderVM.floorToCast.value.floor_master != null ?

            SizedBox(
              width:  double.maxFinite,
              child: TextFormField(
                onTap: (){
                  Get.to(SearchFloor(
                      onPop:(){
                        setState(() {
                          print(neworderVM.floorController.value.text);
                        });
                      }
                  ));
                },
                scrollPadding:
                EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                controller: neworderVM.floorController.value,
                autofocus: false,
                obscureText: false,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                maxLines:  1,
                decoration: InputDecoration(
                  hintText: "Eg Floor to cast",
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
                validator:  (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select floor';
                  }
                  return null;
                },
                readOnly: true,
              ),
            )
                :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.floorController.value,
              hintText: "Eg Floor to Cast",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              prefix: Container(
                margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                child: CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
              ),
              prefixConstraints: BoxConstraints(
                maxHeight: 48.v,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select floor';
                }
                return null;
              },
            )
          ],
        ),
      ),
    );
  }


  // Widget _buildFloorCastSection(BuildContext context) {
  //   return Container(
  //     width: double.maxFinite,
  //     padding: EdgeInsets.symmetric(horizontal: 32.h),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           "Floor to Cast",
  //           style: theme.textTheme.bodyMedium,
  //         ),
  //         CustomSearchView(
  //           controller: neworderVM.searchController.value,
  //           hintText: "Eg. Floor to cast",
  //         )
  //       ],
  //     ),
  //   );
  // }

  /// Section Widget
  Widget _buildMunicipalityApprovalSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(
        left: 24.h,
        right: 20.h,
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Muncipality/Consultant Approved",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch3.value,
                  onChange: (value) {
                    setState(() {
                      neworderVM.isSelectedSwitch3.value = value;
                    });
                  },
                ),

              ],
            ),
          ),
          SizedBox(height: 18.v),
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Pump Required",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch4.value,
                  onChange: (value) {
                    print(value);
                    setState(() {
                      neworderVM.isSelectedSwitch4.value = value;
                      neworderVM.pumpRateCodeController.value.text = '';
                      neworderVM.isSelectedSwitch41.value = false ;
                      neworderVM.isSelectedSwitch42.value = false ;
                      neworderVM.isSelectedSwitch43.value = false ;
                      neworderVM.placingBoomLengthController.value.text = '' ;
                    });

                  },
                )
              ],
            ),
          ),

          SizedBox(height: 14.v),
          neworderVM.isSelectedSwitch4 == true ?
          Column(
            //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Pump Rate Code",
                style: theme.textTheme.bodyMedium,
              ),
              neworderVM.pumpRateCode.value.pump != null ?
              CustomDropdown<Pump>.search(
                decoration: CustomDropdownDecoration(
                  closedBorder: Border.all(color: Colors.grey.shade500),
                  closedBorderRadius: BorderRadius.circular(8.0),
                  expandedBorderRadius: BorderRadius.circular(8.0),
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontFamily: 'bebas',
                  ),
                ),
                hintText: 'Select Pump Rate',
                items:  neworderVM.pumpRateCode.value.pump,
                excludeSelected: false,
                onChanged: (value) {
                  //   neworderVM.pumpRateCodeController.value.text = value!.product_des!;
                  neworderVM.pumpRateCodeController.value.text = value!.product_code_pump!;
                  //_refreshDatadropdown(value?.id);
                  //   log('changing value to: $value');
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select pump rate';
                  }
                  return null; // Return null if the input is valid
                },
              )
                  :
              CustomTextFormField(
                readonly: true,
                controller: neworderVM.pumpRateController.value,
                hintText: "Eg. Pump Rate code",
                hintStyle: CustomTextStyles.bodyMediumGray500,
                prefix: Container(
                  margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgRewind,
                    height: 24.adaptSize,
                    width: 24.adaptSize,
                  ),
                ),
                prefixConstraints: BoxConstraints(
                  maxHeight: 48.v,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select value';
                  }
                  return null;
                },
              ),

              SizedBox(height: 14.v),
              Container(
                  width: MediaQuery.of(context).size.width,
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(flex:8,child: Text(
                        "More than 2 pumps required",
                        style: theme.textTheme.bodyMedium,
                      ),),
                      Expanded(flex:2,child:   CustomSwitch(
                        // margin: EdgeInsets.only(right: 4.h),
                        value: neworderVM.isSelectedSwitch41.value,
                        onChange: (value) {
                          setState(() {
                            neworderVM.isSelectedSwitch41.value = value;
                          });

                        },
                      ),

                      )

                    ],
                  )),

              SizedBox(height: 14.v),
              Container(
                  width: MediaQuery.of(context).size.width,
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(flex:8,child:  Text(
                        "Extra Pipe Line Required",
                        style: theme.textTheme.bodyMedium,
                      ),),
                      Expanded(flex:2,child:    CustomSwitch(
                        // margin: EdgeInsets.only(right: 4.h),
                        value: neworderVM.isSelectedSwitch42.value,
                        onChange: (value) {
                          setState(() {
                            neworderVM.isSelectedSwitch42.value = value;
                          });

                        },
                      ),

                      )

                    ],
                  )),

              SizedBox(height: 14.v),
              Container(
                  width: MediaQuery.of(context).size.width,
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(flex:8,child:  Text(
                        "Placing boom Required",
                        style: theme.textTheme.bodyMedium,
                      ),),
                      Expanded(flex:2,child:    CustomSwitch(
                        margin: EdgeInsets.only(right: 4.h),
                        value: neworderVM.isSelectedSwitch43.value,
                        onChange: (value) {
                          setState(() {
                            neworderVM.isSelectedSwitch43.value = value;
                          });

                        },
                      ),

                      )

                    ],
                  )),

              SizedBox(height: 14.v),
              Text(
                "Pump Length",
                style: theme.textTheme.bodyMedium,
              ),
              neworderVM.pumpLength.value.boomlength != null ?

              CustomDropdown<Boomlength>.search(
                decoration: CustomDropdownDecoration(
                  closedBorder: Border.all(color: Colors.grey.shade500),
                  expandedBorderRadius: BorderRadius.circular(8.0),
                  closedBorderRadius: BorderRadius.circular(8.0),
                  hintStyle: CustomTextStyles.bodyMediumGray500,
                ),
                hintText: 'Select Pump Length',
                items:  neworderVM.pumpLength.value.boomlength,
                excludeSelected: false,
                onChanged: (value) {
                  neworderVM.placingBoomLengthController.value.text = value!.boom_length!;
                  // neworderVM.placingBoomLengthController.value.text = value.boom_length!;
                  //_refreshDatadropdown(value?.id);
                  //   log('changing value to: $value');
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select pump length';
                  }
                  return null; // Return null if the input is valid
                },
              ) :

              CustomTextFormField(
                readonly: true,
                controller: neworderVM.placingBoomLengthController.value,
                hintText: "Eg. Pump Length",
                hintStyle: CustomTextStyles.bodyMediumGray500,
                prefix: Container(
                  margin: EdgeInsets.fromLTRB(12.h, 12.v, 4.h, 12.v),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgRewind,
                    height: 24.adaptSize,
                    width: 24.adaptSize,
                  ),
                ),
                prefixConstraints: BoxConstraints(
                  maxHeight: 48.v,
                ),
              ),
            ],
          ) : Container()

        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildMaxQtySection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Maximum Qty Required Per Mixer",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: neworderVM.entertheqtyPermixerController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the Qty",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter value';
              }
              return null;
            },
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}')),
            ],
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildIntervalTrucksSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Interval Between Trucks",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: neworderVM.entertheIntervalController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the interval",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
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

  /// Section Widget
  Widget _buildHourlyQtySection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Per Hour Qty Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: neworderVM.entertheqtyperhourController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the Qty/Hr",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}')),
            ],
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

  /// Section Widget
  Widget _buildRoadAccessSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(
        left: 24.h,
        right: 20.h,
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Road Access Permission Required",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch5.value,
                  onChange: (value) {
                    setState(() {
                      neworderVM.isSelectedSwitch5.value = value;
                    });
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildRemarksSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Remarks",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: neworderVM.enteryourRemarkController.value,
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
              return null; // Return null if the field is valid
            },
          )
        ],
      ),
    );
  }



  showArtSweetAlertDialog(BuildContext context) {
    String productDetails = '''
Product name: ${neworderVM.productNameController.value.text}
Product Code: ${neworderVM.productCodeController.value.text}
Order quantity: ${neworderVM.enterquantityvaController.value.text}
''';

    ArtSweetAlert.show(
      context: context,
      artDialogArgs: ArtDialogArgs(
        type: ArtSweetAlertType.warning,
        title: "Confirm New Order",
        text: productDetails,
        showCancelBtn: true,
        confirmButtonText: "Confirm",
        cancelButtonText: "Cancel",
        confirmButtonColor: Color(0xff1c4584),
        onConfirm: () {
          Navigator.of(context).pop();
          neworderVM.neworderApi(context);

          Fluttertoast.showToast(
            msg: "Order submitted successfully!",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        },
        onCancel: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  /// Section Widget

  bool isSubmitting = false;

  Widget _buildSubmitOrderSection(BuildContext context) {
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
            onPressed: isSubmitting
                ? null
                : () async {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  isSubmitting = true;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Processing Data')),
                );

                await showArtSweetAlertDialog(context);

                // Simulate some processing or network request (remove this in real code)
                await Future.delayed(Duration(seconds: 2));

                setState(() {
                  isSubmitting = false; // Re-enable button after processing
                });
              }
            },
            decoration: BoxDecoration(
              color: isSubmitting ? Colors.grey : Color(0xff1c4584), // Change color when disabled
              borderRadius: BorderRadius.circular(18),
            ),
            text: "Submit Order",
            margin: EdgeInsets.only(right: 4.h),
          ),
          SizedBox(height: 20.v),
        ],
      ),
    );
  }

/// Common widget
// Widget _buildSupplyDateSection(
//   BuildContext context, {
//   required String selectDateText,
// }) {
//   return Container(
//     width: double.maxFinite,
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Text(
//         //   "Entry Supply Date",
//         //   style: theme.textTheme.bodyMedium,
//         // ),
//         CustomTextFormField(
//           controller: neworderVM.supplydateInputController.value,
//           textInputType: TextInputType.datetime,
//           hintText: "",
//           hintStyle: CustomTextStyles.bodyMediumGray500,
//           prefix: Container(
//             margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
//             child: CustomImageView(
//               imagePath: ImageConstant.imgLockGray700,
//               height: 18.adaptSize,
//               width: 18.adaptSize,
//             ),
//           ),
//           prefixConstraints: BoxConstraints(
//             maxHeight: 48.v,
//           ),
//         )
//       ],
//     ),
//   );;
// }
}




class SearchDialog extends StatefulWidget {
  final VoidCallback onPop;

  SearchDialog({Key? key, required this.onPop}) : super(key: key);

  @override
  _SearchDialogState createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  String searchQuery = '';
  final neworderVM = Get.put(NeworderViewModel());
  TextEditingController searchController = TextEditingController();
  List<CNCR> filteredItems = [];

  @override
  void initState() {
    super.initState();
    // Initialize filteredItems with all items
    filteredItems = neworderVM.projectproduct.value.cncr ?? [];
    searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterItems);
    searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    setState(() {
      filteredItems = neworderVM.projectproduct.value.cncr
          ?.where((item) =>
          item.product_des!.toLowerCase().contains(searchController.text.toLowerCase()))
          .toList() ??
          [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Product Name"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search Products',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: filteredItems.isNotEmpty
                ? ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return ListTile(
                  title: Text(item.product_des ?? 'Unknown Product'),
                  onTap: () {
                    neworderVM.productNameController.value.text = item.product_des ?? '';
                    neworderVM.productCodeController.value.text = item.product_code ?? '';
                    widget.onPop();
                    Navigator.of(context).pop();
                  },
                );
              },
            )
                : Center(
              child: Text(
                'No products found',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class SearchStructure extends StatefulWidget {
  final VoidCallback onPop;

  SearchStructure({Key? key, required this.onPop}) : super(key: key);

  @override
  _SearchStructureState createState() => _SearchStructureState();
}

class _SearchStructureState extends State<SearchStructure> {
  String searchQuery = '';
  final neworderVM = Get.put(NeworderViewModel());
  final _formKey = GlobalKey<FormState>();
  Element_type? _selectedStructure;
  TextEditingController searchController = TextEditingController();
  List<Element_type> filteredItems = [];

  @override
  void initState() {
    super.initState();
    // Initialize filteredItems with all items from element_type list
    filteredItems = neworderVM.projectproduct.value.element_type ?? [];
    searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterItems);
    searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    setState(() {
      filteredItems = neworderVM.projectproduct.value.element_type
          ?.where((item) =>
          item.description!.toLowerCase().contains(searchController.text.toLowerCase()))
          .toList() ??
          [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Structure"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'Search Structure',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Expanded(
              child: filteredItems.isNotEmpty
                  ? ListView.builder(
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  return ListTile(
                    title: Text(item.description ?? 'Unknown Structure'),
                    onTap: () {
                      _selectedStructure = item;
                      neworderVM.stuctrevalueController.value.text = item.description ?? '';
                      neworderVM.egstuctrevalueController.value.text = item.code ?? '';
                      widget.onPop();
                      Navigator.of(context).pop();
                    },
                  );
                },
              )
                  : Center(
                child: Text(
                  'No structures found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class SearchFloor extends StatefulWidget {
  final VoidCallback onPop;

  SearchFloor({Key? key, required this.onPop}) : super(key: key);

  @override
  _SearchFloorState createState() => _SearchFloorState();
}

class _SearchFloorState extends State<SearchFloor> {
  String searchQuery = '';
  final neworderVM = Get.put(NeworderViewModel());
  TextEditingController searchController = TextEditingController();
  List<Floor_master> filteredItems = [];

  @override
  void initState() {
    super.initState();
    // Initialize filteredItems with all items from floor_master list
    filteredItems = neworderVM.projectproduct.value.floor_master ?? [];
    searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterItems);
    searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    setState(() {
      filteredItems = neworderVM.projectproduct.value.floor_master
          ?.where((item) =>
          item.name!.toLowerCase().contains(searchController.text.toLowerCase()))
          .toList() ??
          [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Floor"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search Floor to Cast',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: filteredItems.isNotEmpty
                ? ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return ListTile(
                  title: Text(item.name ?? 'Unknown Floor'),
                  onTap: () {
                    neworderVM.floorController.value.text = item.name ?? '';
                    neworderVM.floorCodeController.value.text = item.code ?? '';
                    widget.onPop();
                    Navigator.of(context).pop();
                  },
                );
              },
            )
                : Center(
              child: Text(
                'No floors found',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
