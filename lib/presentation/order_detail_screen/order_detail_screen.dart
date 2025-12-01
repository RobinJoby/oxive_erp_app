import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_switch.dart';
import '../../widgets/custom_text_form_field.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class OrderDetailScreen extends StatelessWidget {
  OrderDetailScreen({Key? key})
      : super(
          key: key,
        );

  TextEditingController customervalueController = TextEditingController();

  TextEditingController locationController = TextEditingController();

  TextEditingController nearbybranchvalController = TextEditingController();

  TextEditingController nameController = TextEditingController();

  TextEditingController productremarksvController = TextEditingController();

  TextEditingController orderquantityvaController = TextEditingController();

  TextEditingController orderquantityva1Controller = TextEditingController();

  bool isSelectedSwitch = false;

  bool isSelectedSwitch1 = false;

  TextEditingController timeController = TextEditingController();

  bool isSelectedSwitch2 = false;

  bool isSelectedSwitch3 = false;

  TextEditingController orderquantityva2Controller = TextEditingController();

  TextEditingController productremarksv1Controller = TextEditingController();

  TextEditingController orderquantityva3Controller = TextEditingController();

  bool isSelectedSwitch4 = false;

  TextEditingController remarksvalueController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                children: [_buildAppBar(context), SizedBox(height: 94.v)],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  height: 1860.v,
                  margin: EdgeInsets.only(left: 32.h),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgEllipse93,
                        height: 580.v,
                        width: 272.h,
                        alignment: Alignment.topRight,
                        margin: EdgeInsets.only(top: 364.v),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgGroupOnprimary,
                        height: 472.v,
                        width: double.maxFinite,
                        alignment: Alignment.topLeft,
                        margin: EdgeInsets.only(
                          left: 26.h,
                          top: 340.v,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildProjectDemoRow(context),
                          SizedBox(height: 16.v),
                          _buildSupplyRequestedDateColumn(
                            context,
                            supply: "Entry Date",
                            p30march2024: "20, March 2024",
                          ),
                          SizedBox(height: 16.v),
                          _buildCustomerColumn(context),
                          SizedBox(height: 16.v),
                          _buildProductCodeColumn(
                            context,
                            productcode: "Project",
                            slurry600opc: "Project Demo -2024",
                          ),
                          SizedBox(height: 16.v),
                          _buildProjectLocationColumn(context),
                          SizedBox(height: 16.v),
                          _buildNearbyBranchColumn(context),
                          SizedBox(height: 16.v),
                          _buildProductNameColumn(context),
                          SizedBox(height: 16.v),
                          _buildProductCodeColumn(
                            context,
                            productcode: "Product Code",
                            slurry600opc: "Slurry 600 OPC",
                          ),
                          SizedBox(height: 16.v),
                          _buildProductRemarksColumn(context),
                          SizedBox(height: 16.v),
                          _buildOrderQuantityColumn(context),
                          SizedBox(height: 16.v),
                          _buildCubeMouldsColumn(context),
                          SizedBox(height: 16.v),
                          _buildTechnicianRequiredRow(context),
                          SizedBox(height: 16.v),
                          _buildDryMixRow(context),
                          SizedBox(height: 16.v),
                          _buildSupplyRequestedDateColumn(
                            context,
                            supply: "Supply Requested Date",
                            p30march2024: "30, March 2024",
                          ),
                          SizedBox(height: 16.v),
                          _buildRequestedStartTimeColumn(context),
                          SizedBox(height: 16.v),
                          _buildProductCodeColumn(
                            context,
                            productcode: "Structure to be casted",
                            slurry600opc: "Class E- SubStructural Members",
                          ),
                          SizedBox(height: 16.v),
                          _buildProductCodeColumn(
                            context,
                            productcode: "Floor to Cast",
                            slurry600opc: "3rd Floor",
                          ),
                          SizedBox(height: 16.v),
                          _buildMunicipalityApprovedRow(context),
                          SizedBox(height: 16.v),
                          _buildPumpRequiredRow(context),
                          SizedBox(height: 16.v),
                          _buildMaximumQtyColumn(context),
                          SizedBox(height: 16.v),
                          _buildIntervalBetweenTrucksColumn(context),
                          SizedBox(height: 16.v),
                          _buildPerHourQtyColumn(context),
                          SizedBox(height: 16.v),
                          _buildRoadAccessPermissionRow(context),
                          SizedBox(height: 16.v),
                          _buildRemarksColumn(context)
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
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
  Widget _buildProjectDemoRow(BuildContext context) {
    return SizedBox(
      width: 358.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              "Project Demo - 2024",
              style: CustomTextStyles.bodyLargePrimaryContainer,
            ),
          ),
          Text(
            "Pending",
            style: CustomTextStyles.bodyMediumOnError,
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildCustomerColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: customervalueController,
            hintText: "Edvin Joe",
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
  Widget _buildProjectLocationColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Project Location",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: locationController,
            hintText: "Masdar City",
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
    );
  }

  /// Section Widget
  Widget _buildNearbyBranchColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Near By Branch",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: nearbybranchvalController,
            hintText: "Sharjah",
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
    );
  }

  /// Section Widget
  Widget _buildProductNameColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Product Name",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: nameController,
            hintText: "C (SSLURRY 600 OPC)",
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
    );
  }

  /// Section Widget
  Widget _buildProductRemarksColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Product Remarks",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: productremarksvController,
            hintText: "2",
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
  Widget _buildOrderQuantityColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Quantity",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: orderquantityvaController,
            hintText: "2.0",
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
  Widget _buildCubeMouldsColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "No: of Cube Moulds Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: orderquantityva1Controller,
            hintText: "2.0",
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
  Widget _buildTechnicianRequiredRow(BuildContext context) {
    return SizedBox(
      width: 362.h,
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
  Widget _buildDryMixRow(BuildContext context) {
    return SizedBox(
      width: 362.h,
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
  Widget _buildRequestedStartTimeColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Requested Start Time",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: timeController,
            hintText: "07:30:00",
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
  Widget _buildMunicipalityApprovedRow(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Muncipality/Consultant Approved",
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
  Widget _buildPumpRequiredRow(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Pump Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSwitch(
            value: isSelectedSwitch3,
            onChange: (value) {
              isSelectedSwitch3 = value;
            },
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildMaximumQtyColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Maximum Qty Required Per Mixer",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: orderquantityva2Controller,
            hintText: "2.0",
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
  Widget _buildIntervalBetweenTrucksColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Interval Between Trucks",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: productremarksv1Controller,
            hintText: "2",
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
  Widget _buildPerHourQtyColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Per Hour Qty Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: orderquantityva3Controller,
            hintText: "2.0",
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
  Widget _buildRoadAccessPermissionRow(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Road Access Permission Required",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSwitch(
            value: isSelectedSwitch4,
            onChange: (value) {
              isSelectedSwitch4 = value;
            },
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildRemarksColumn(BuildContext context) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Remarks",
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: remarksvalueController,
            hintText: "No Remarks!",
            textInputAction: TextInputAction.done,
            maxLines: 5,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 12.v,
            ),
          )
        ],
      ),
    );
  }

  /// Common widget
  Widget _buildProductCodeColumn(
    BuildContext context, {
    required String productcode,
    required String slurry600opc,
  }) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            productcode,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: appTheme.gray700,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10.h,
              vertical: 8.v,
            ),
            decoration: AppDecoration.outlineGray40001.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder10,
            ),
            width: double.maxFinite,
            child: Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgRewind,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(left: 4.h),
                    child: Text(
                      slurry600opc,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: appTheme.gray700,
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Common widget
  Widget _buildSupplyRequestedDateColumn(
    BuildContext context, {
    required String supply,
    required String p30march2024,
  }) {
    return SizedBox(
      width: 362.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            supply,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: appTheme.gray700,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 14.h,
              vertical: 10.v,
            ),
            decoration: AppDecoration.outlineGray40001.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder10,
            ),
            width: double.maxFinite,
            child: Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgCalendar1,
                  height: 18.adaptSize,
                  width: 18.adaptSize,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 6.h),
                  child: Text(
                    p30march2024,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: appTheme.gray700,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
