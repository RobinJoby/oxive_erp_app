import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_switch.dart';
import '../../widgets/custom_text_form_field.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class NewOrderTwoScreen extends StatelessWidget {
  NewOrderTwoScreen({Key? key})
      : super(
          key: key,
        );

  List<String> dropdownItemList = ["Item One", "Item Two", "Item Three"];

  TextEditingController enterQuantityController = TextEditingController();

  TextEditingController enterCountController = TextEditingController();

  bool isSelectedSwitch = false;

  bool isSelectedSwitch1 = false;

  bool isSelectedSwitch2 = false;

  TextEditingController supplyDateController = TextEditingController();

  TextEditingController startTimeController = TextEditingController();

  TextEditingController structureDetailsController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Form(
              key: _formKey,
              child: Container(
                height: 888.v,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: 156.h,
                        padding: EdgeInsets.symmetric(vertical: 12.v),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              ImageConstant.imgEllipse94,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildAppBar(context),
                            SizedBox(height: 24.v),
                            Text(
                              "New Order",
                              style: CustomTextStyles.bodyLargePrimaryContainer,
                            ),
                            SizedBox(height: 42.v)
                          ],
                        ),
                      ),
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgEllipse93,
                      height: 454.v,
                      width: 272.h,
                      alignment: Alignment.bottomRight,
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgGroupOnprimary,
                      height: 472.v,
                      width: double.maxFinite,
                      alignment: Alignment.bottomLeft,
                      margin: EdgeInsets.only(
                        left: 60.h,
                        bottom: 6.v,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(
                        left: 24.h,
                        right: 20.h,
                        bottom: 42.v,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 8.h),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                CustomImageView(
                                  imagePath: ImageConstant.imgGroup33623Gray200,
                                  height: 20.v,
                                  width: double.maxFinite,
                                  margin: EdgeInsets.only(
                                    left: 46.h,
                                    right: 48.h,
                                  ),
                                ),
                                SizedBox(height: 14.v),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Product Remarks",
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: 2.h),
                                  child: CustomDropDown(
                                    hintText: "Your Remarks",
                                    items: dropdownItemList,
                                  ),
                                ),
                                SizedBox(height: 14.v),
                                _buildProjectDetails(context),
                                SizedBox(height: 14.v),
                                _buildProjectRequirements(context),
                                SizedBox(height: 18.v),
                                _buildTechnicianRequired(context),
                                SizedBox(height: 18.v),
                                _buildDryMix(context),
                                SizedBox(height: 18.v),
                                _buildTemperatureControl(context),
                                SizedBox(height: 16.v),
                                _buildSupplyDetails(context),
                                SizedBox(height: 14.v),
                                _buildTimeDetails(context),
                                SizedBox(height: 14.v),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Structure to be casted",
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                                _buildStructureDetails(context),
                                SizedBox(height: 18.v),
                                _buildSaveButton(context)
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 53.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDownPrimarycontainer,
        margin: EdgeInsets.only(left: 29.h),
      ),
    );
  }

  /// Section Widget
  Widget _buildEnterQuantity(BuildContext context) {
    return CustomTextFormField(
      controller: enterQuantityController,
      hintText: "Enter Quantity",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 14.h,
        vertical: 12.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectDetails(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Quantity",
            style: theme.textTheme.bodyMedium,
          ),
          _buildEnterQuantity(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildEnterCount(BuildContext context) {
    return CustomTextFormField(
      controller: enterCountController,
      hintText: "Enter the Count",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 14.h,
        vertical: 12.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectRequirements(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "No: of Cube Moulds Required",
            style: theme.textTheme.bodyMedium,
          ),
          _buildEnterCount(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildTechnicianRequired(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Technician Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSwitch(
            value: isSelectedSwitch,
            onChange: (value) {
              isSelectedSwitch = value;
            },
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildDryMix(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Dry Mix",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSwitch(
            value: isSelectedSwitch1,
            onChange: (value) {
              isSelectedSwitch1 = value;
            },
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildTemperatureControl(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "With Temperature",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSwitch(
            value: isSelectedSwitch2,
            onChange: (value) {
              isSelectedSwitch2 = value;
            },
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildSupplyDate(BuildContext context) {
    return CustomTextFormField(
      controller: supplyDateController,
      hintText: "Select Date",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgCalendar1,
          height: 18.adaptSize,
          width: 18.adaptSize,
        ),
      ),
      prefixConstraints: BoxConstraints(
        maxHeight: 48.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildSupplyDetails(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Supply Requested Date",
            style: theme.textTheme.bodyMedium,
          ),
          _buildSupplyDate(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildStartTime(BuildContext context) {
    return CustomTextFormField(
      controller: startTimeController,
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
    );
  }

  /// Section Widget
  Widget _buildTimeDetails(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Requested Start Time",
            style: theme.textTheme.bodyMedium,
          ),
          _buildStartTime(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildStructureDetails(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.h),
      child: CustomTextFormField(
        controller: structureDetailsController,
        hintText: "Eg. Stuctre",
        hintStyle: CustomTextStyles.bodyMediumGray500,
        textInputAction: TextInputAction.done,
        textInputType: TextInputType.visiblePassword,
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
        obscureText: true,
      ),
    );
  }

  /// Section Widget
  Widget _buildSaveButton(BuildContext context) {
    return CustomOutlinedButton(
      onPressed: (){
        Navigator.pushNamed(context, RouteName.newOrderThreeScreen);
      },
      text: "Save",
      margin: EdgeInsets.only(right: 2.h),
    );
  }
}
