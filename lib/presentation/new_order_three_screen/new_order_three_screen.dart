import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_switch.dart';
import '../../widgets/custom_text_form_field.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class NewOrderThreeScreen extends StatelessWidget {
  NewOrderThreeScreen({Key? key})
      : super(
          key: key,
        );

  TextEditingController timeZoneInputController = TextEditingController();

  bool isSelectedSwitch = false;

  bool isSelectedSwitch1 = false;

  TextEditingController maxQtyPerMixerController = TextEditingController();

  TextEditingController truckIntervalController = TextEditingController();

  TextEditingController hourlyQtyController = TextEditingController();

  bool isSelectedSwitch2 = false;

  TextEditingController remarksInputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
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
                  bottom: 60.v,
                ),
                padding: EdgeInsets.symmetric(horizontal: 8.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.imgGroup33623Gray20020x270,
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
                              "Floor to Cast",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          _buildTimeZoneInput(context),
                          SizedBox(height: 18.v),
                          _buildMunicipalityApproval(context),
                          SizedBox(height: 18.v),
                          _buildPumpRequirement(context),
                          SizedBox(height: 14.v),
                          _buildProject(context),
                          SizedBox(height: 14.v),
                          _buildProject1(context),
                          SizedBox(height: 14.v),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Per Hour Qty Required",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          _buildHourlyQty(context),
                          SizedBox(height: 18.v),
                          _buildRoadAccessPermission(context),
                          SizedBox(height: 14.v),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Remarks",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          _buildRemarksInput(context),
                          SizedBox(height: 18.v),
                          _buildSubmitOrderButton(context)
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
  Widget _buildTimeZoneInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.h),
      child: CustomTextFormField(
        controller: timeZoneInputController,
        hintText: "Eg. Floor to cast",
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
    );
  }

  /// Section Widget
  Widget _buildMunicipalityApproval(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Muncipality/Consultant Approved",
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
  Widget _buildPumpRequirement(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Pump Required",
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
  Widget _buildMaxQtyPerMixer(BuildContext context) {
    return CustomTextFormField(
      controller: maxQtyPerMixerController,
      hintText: "Enter the Qty",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 14.h,
        vertical: 12.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildProject(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Maximum Qty Required Per Mixer",
            style: theme.textTheme.bodyMedium,
          ),
          _buildMaxQtyPerMixer(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildTruckInterval(BuildContext context) {
    return CustomTextFormField(
      controller: truckIntervalController,
      hintText: "Enter the interval",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 14.h,
        vertical: 12.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildProject1(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Interval Between Trucks",
            style: theme.textTheme.bodyMedium,
          ),
          _buildTruckInterval(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildHourlyQty(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.h),
      child: CustomTextFormField(
        controller: hourlyQtyController,
        hintText: "Enter the Qty/Hr",
        hintStyle: CustomTextStyles.bodyMediumGray500,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14.h,
          vertical: 12.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildRoadAccessPermission(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Road Access Permission Required",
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
  Widget _buildRemarksInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.h),
      child: CustomTextFormField(
        controller: remarksInputController,
        hintText: "Enter your remarks",
        hintStyle: CustomTextStyles.bodyMediumGray500,
        textInputAction: TextInputAction.done,
        maxLines: 5,
        contentPadding: EdgeInsets.all(14.h),
      ),
    );
  }

  /// Section Widget
  Widget _buildSubmitOrderButton(BuildContext context) {
    return CustomOutlinedButton(
      text: "Submit Order",
      margin: EdgeInsets.only(right: 2.h),
    );
  }
}
