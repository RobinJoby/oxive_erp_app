import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:oxive/widgets/custom_drop_down.dart';
import '../../controller/neworder/neworder_view_model.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_search_view.dart';
import '../../widgets/custom_switch.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_button2/dropdown_button2.dart';


class MyOrderDetails extends StatefulWidget {
  String order_number;
  MyOrderDetails({Key? key,required this.order_number})
      : super(
    key: key,
  );

  @override
  State<MyOrderDetails> createState() => _MyOrderDetailsState();
}

class _MyOrderDetailsState extends State<MyOrderDetails> {
  final neworderVM = Get.put(NeworderViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();
    neworderVM.getmyorderdetails(widget.order_number);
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
        title: Text('Order Details', style: TextStyle(color: Colors.black)),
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
                      // _buildSubmitOrderSection(context)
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
    return  Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Entry Date",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            readonly: true,
            controller: neworderVM.entrydateInputController.value,
            textInputType: TextInputType.datetime,
            hintText: "10/11/2024",
            hintStyle: CustomTextStyles.bodyMediumGray500,
          )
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

          CustomTextFormField(
            readonly: true,
            controller: neworderVM.projectCodeController.value,
            hintText: "",
            hintStyle: CustomTextStyles.bodyMediumGray500,
          )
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
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.locationController.value,
              hintText: "",
              hintStyle: CustomTextStyles.bodyMediumGray500,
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
            Text(
              "Near By Branch",
              style: theme.textTheme.bodyMedium,
            ),
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.stationCodeController.value,
              hintText: "Eg. Near By Branch",
              hintStyle: CustomTextStyles.bodyMediumGray500,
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Product Name",
              style: theme.textTheme.bodyMedium,
            ),
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.productNameController.value,
              hintText: "Eg Concrete",
              hintStyle: CustomTextStyles.bodyMediumGray500,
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
        margin: EdgeInsets.only(bottom: 15.v),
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
            )
          ],
        ),
      ),
    );
  }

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
              readonly: true,
              controller: neworderVM.yourremarksvaluController.value,
              hintText: "Your Remarks",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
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
              readonly: true,
              controller: neworderVM.enterquantityvaController.value,
              textInputType: TextInputType.number,
              hintText: "Enter Quantity",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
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
        margin: EdgeInsets.only(bottom: 56.v),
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
              readonly: true,
              controller: neworderVM.enterthecountController.value,
              textInputType: TextInputType.number,
              hintText: "Enter the Count",
              hintStyle: CustomTextStyles.bodyMediumGray500,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.h,
                vertical: 12.v,
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectDetailsSection(BuildContext context) {
    print(neworderVM.isSelectedSwitch);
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
                    });
                  },
                )
              ],
            ),
          ),

          neworderVM.isSelectedSwitch2 == true ?
          Column(
            children: [
              Text(
                "Temperature Code",
                style: theme.textTheme.bodyMedium,
              ),
              neworderVM.temperatureCode.value.temperature != null ?
              DropdownButtonFormField2<String>(
                isExpanded: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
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
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Supply Requested Date",
            style: theme.textTheme.bodyMedium,
          ),
          SizedBox(
            width: double.maxFinite,
            child: _buildSupplyDateSection(
              context,
              selectDateText: "Select Date",
            ),
          )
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
          CustomTextFormField(
            readonly: true,
            controller: neworderVM.timeController.value,
            textInputType: TextInputType.datetime,
            hintText: "Select Time",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            prefix: Container(
              margin: EdgeInsets.fromLTRB(12.h, 12.v, 2.h, 12.v),
              child: CustomImageView(
                imagePath: ImageConstant.imgClock,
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
            // neworderVM.structurevalue.value.element_type != null ?
            // DropdownButtonFormField2<String>(
            //   isExpanded: true,
            //   decoration: InputDecoration(
            //     // Add Horizontal padding using menuItemStyleData.padding so it matches
            //     // the menu padding when button's width is not specified.
            //     contentPadding: const EdgeInsets.symmetric(vertical: 16),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(15),
            //     ),
            //     // Add more decoration..
            //   ),
            //   hint: const Text(
            //     'Select Struture',
            //     style: TextStyle(fontSize: 14),
            //   ),
            //   items: neworderVM.structurevalue.value.element_type!
            //       .map((item) => DropdownMenuItem<String>(
            //     value: item.code.toString()+"-",
            //     child: Text(
            //       item.description.toString(),
            //       style: const TextStyle(
            //         fontSize: 14,
            //       ),
            //     ),
            //   ))
            //       .toList(),
            //   onChanged: (value) {
            //     //Do something when selected item is changed.
            //     neworderVM.egstuctrevalueController.value.text = value.toString();
            //   },
            //   onSaved: (value) {
            //     neworderVM.egstuctrevalueController.value.text = value.toString();
            //   },
            //   buttonStyleData: const ButtonStyleData(
            //     padding: EdgeInsets.only(right: 8),
            //   ),
            //   iconStyleData: const IconStyleData(
            //     icon: Icon(
            //       Icons.arrow_drop_down,
            //       color: Colors.black45,
            //     ),
            //     iconSize: 24,
            //   ),
            //   dropdownStyleData: DropdownStyleData(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(15),
            //     ),
            //   ),
            //   menuItemStyleData: const MenuItemStyleData(
            //     padding: EdgeInsets.symmetric(horizontal: 16),
            //   ),
            // ) :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.egstuctrevalueController.value,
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
            // neworderVM.floorToCast.value.floor_master != null ?
            // DropdownButtonFormField2<String>(
            //   isExpanded: true,
            //   decoration: InputDecoration(
            //     // Add Horizontal padding using menuItemStyleData.padding so it matches
            //     // the menu padding when button's width is not specified.
            //     contentPadding: const EdgeInsets.symmetric(vertical: 16),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(15),
            //     ),
            //     // Add more decoration..
            //   ),
            //   hint: const Text(
            //     'Select Floor to Cast',
            //     style: TextStyle(fontSize: 14),
            //   ),
            //   items: neworderVM.floorToCast.value.floor_master!
            //       .map((item) => DropdownMenuItem<String>(
            //     value: item.code.toString(),
            //     child: Text(
            //       item.name.toString(),
            //       style: const TextStyle(
            //         fontSize: 14,
            //       ),
            //     ),
            //   ))
            //       .toList(),
            //   onChanged: (value) {
            //     //Do something when selected item is changed.
            //     neworderVM.floorCodeController.value.text = value.toString();
            //   },
            //   onSaved: (value) {
            //     neworderVM.floorCodeController.value.text = value.toString();
            //   },
            //   buttonStyleData: const ButtonStyleData(
            //     padding: EdgeInsets.only(right: 8),
            //   ),
            //   iconStyleData: const IconStyleData(
            //     icon: Icon(
            //       Icons.arrow_drop_down,
            //       color: Colors.black45,
            //     ),
            //     iconSize: 24,
            //   ),
            //   dropdownStyleData: DropdownStyleData(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(15),
            //     ),
            //   ),
            //   menuItemStyleData: const MenuItemStyleData(
            //     padding: EdgeInsets.symmetric(horizontal: 16),
            //   ),
            // ) :
            CustomTextFormField(
              readonly: true,
              controller: neworderVM.floorCodeController.value,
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
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildMunicipalityApprovalSection(BuildContext context) {
    print(neworderVM.isSelectedSwitch3);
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
                  "Pump Required",
                  style: theme.textTheme.bodyMedium,
                ),
                CustomSwitch(
                  value: neworderVM.isSelectedSwitch4.value,
                  onChange: (value) {
                    print(value);
                    setState(() {
                      neworderVM.isSelectedSwitch4.value = value;
                    });

                  },
                )
              ],
            ),
          ),

          neworderVM.isSelectedSwitch4 == true ?
          Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pump Rate Code",
                style: theme.textTheme.bodyMedium,
              ),
              CustomTextFormField(
                readonly: true,
                controller: neworderVM.pumpRateController.value,
                hintText: "Eg. Pump Rate code",
                hintStyle: CustomTextStyles.bodyMediumGray500,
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
              CustomTextFormField(
                readonly: true,
                controller: neworderVM.placingBoomLengthController.value,
                hintText: "Eg. Pump Length",
                hintStyle: CustomTextStyles.bodyMediumGray500,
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
            readonly: true,
            controller: neworderVM.entertheqtyPermixerController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the Qty",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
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
            readonly: true,
            controller: neworderVM.entertheIntervalController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the interval",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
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
            readonly: true,
            controller: neworderVM.entertheqtyperhourController.value,
            textInputType: TextInputType.number,
            hintText: "Enter the Qty/Hr",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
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
            readonly: true,
            controller: neworderVM.enteryourRemarkController.value,
            textInputType: TextInputType.text,
            hintText: "Enter your remarks",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            textInputAction: TextInputAction.done,
            maxLines: 5,
            contentPadding: EdgeInsets.all(14.h),
          )
        ],
      ),
    );
  }

  /// Section Widget
  // Widget _buildSubmitOrderSection(BuildContext context) {
  //   return Container(
  //     width: double.maxFinite,
  //     margin: EdgeInsets.only(
  //       left: 24.h,
  //       right: 20.h,
  //     ),
  //     padding: EdgeInsets.symmetric(horizontal: 8.h),
  //     child: Column(
  //       children: [
  //         CustomOutlinedButton(
  //           onPressed: (){
  //             neworderVM.neworderApi(context);
  //
  //           },
  //           decoration: BoxDecoration(
  //               color: Color(0xff1c4584),
  //               borderRadius: BorderRadius.circular(18)
  //           ),
  //           text: "Submit Order",
  //           margin: EdgeInsets.only(right: 4.h),
  //         ),
  //         SizedBox(height: 20.v),
  //       ],
  //     ),
  //   );
  // }


  /// Common widget
  Widget _buildSupplyDateSection(
      BuildContext context, {
        required String selectDateText,
      }) {
    return Container(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   "Entry Supply Date",
          //   style: theme.textTheme.bodyMedium,
          // ),
          CustomTextFormField(
            readonly: true,
            controller: neworderVM.supplydateInputController.value,
            textInputType: TextInputType.datetime,
            hintText: "",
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
    );;
  }
}

