import 'package:flutter/material.dart';
import 'package:oxive/res/routes/routes_name.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_search_view.dart';
import '../../widgets/custom_text_form_field.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class MyOrdersOneScreen extends StatelessWidget {
  MyOrdersOneScreen({Key? key})
      : super(
          key: key,
        );

  List<String> dropdownItemList = ["Item One", "Item Two", "Item Three"];

  TextEditingController customerInputController = TextEditingController();

  TextEditingController projectInputController = TextEditingController();

  TextEditingController locationInputController = TextEditingController();

  TextEditingController searchController = TextEditingController();

  TextEditingController searchController1 = TextEditingController();

  TextEditingController searchController2 = TextEditingController();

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
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: 156.h,
                        padding: EdgeInsets.symmetric(vertical: 10.v),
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
                            SizedBox(height: 44.v)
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
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 8.h),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                CustomImageView(
                                  imagePath: ImageConstant.imgGroup33623,
                                  height: 20.v,
                                  width: double.maxFinite,
                                  margin: EdgeInsets.only(
                                    left: 46.h,
                                    right: 50.h,
                                  ),
                                ),
                                SizedBox(height: 16.v),
                                _buildDateSection(context),
                                SizedBox(height: 14.v),
                                _buildCustomerSection(context),
                                SizedBox(height: 16.v),
                                _buildProjectSection(context),
                                SizedBox(height: 16.v),
                                _buildLocationSection(context),
                                SizedBox(height: 16.v),
                                _buildBranchSection(context),
                                SizedBox(height: 14.v),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Product Name",
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: 4.h),
                                  child: CustomSearchView(
                                    controller: searchController1,
                                    hintText: "Eg. Product Name",
                                  ),
                                ),
                                SizedBox(height: 14.v),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Product Code",
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: 4.h),
                                  child: CustomSearchView(
                                    controller: searchController2,
                                    hintText: "Eg. Product Code",
                                  ),
                                ),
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
        onTap: (){
          Navigator.pop(context);
        },
        imagePath: ImageConstant.imgArrowDownPrimarycontainer,
        margin: EdgeInsets.only(left: 29.h),
      ),
    );
  }

  /// Section Widget
  Widget _buildDateSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Entry Date",
            style: theme.textTheme.bodyMedium,
          ),
          CustomDropDown(
            hintText: "Select Date",
            items: dropdownItemList,
            prefix: Container(
              margin: EdgeInsets.only(
                left: 16.h,
                right: 6.h,
              ),
              child: CustomImageView(
                imagePath: ImageConstant.imgCalendar1,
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
  Widget _buildCustomerInput(BuildContext context) {
    return CustomTextFormField(
      controller: customerInputController,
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
    );
  }

  /// Section Widget
  Widget _buildCustomerSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer",
            style: theme.textTheme.bodyMedium,
          ),
          _buildCustomerInput(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildProjectInput(BuildContext context) {
    return CustomTextFormField(
      controller: projectInputController,
      hintText: "Eg. Project Name",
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
    );
  }

  /// Section Widget
  Widget _buildProjectSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Project",
            style: theme.textTheme.bodyMedium,
          ),
          _buildProjectInput(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildLocationInput(BuildContext context) {
    return CustomTextFormField(
      controller: locationInputController,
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
    );
  }

  /// Section Widget
  Widget _buildLocationSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Project Location",
            style: theme.textTheme.bodyMedium,
          ),
          _buildLocationInput(context)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildBranchSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Near By Branch",
            style: theme.textTheme.bodyMedium,
          ),
          CustomSearchView(
            controller: searchController,
            hintText: "Eg. Branch Name",
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildSaveButton(BuildContext context) {
    return CustomOutlinedButton(
      onPressed: (){
        Navigator.pushNamed(context, RouteName.newOrderTwoScreen);
      },
      text: "Save",
      margin: EdgeInsets.only(right: 4.h),
    );
  }
}
