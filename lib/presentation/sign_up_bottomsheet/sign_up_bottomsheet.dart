import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_checkbox_button.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:oxive/controller/register/register_view_model.dart';
import 'package:get/get.dart';

// ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class SignUpBottomsheet extends StatelessWidget {
  SignUpBottomsheet({Key? key})
      : super(
          key: key,
        );

  final registerVM = Get.put(RegisterViewModel()) ;

  bool termsConditionsCheckbox = false;

  bool contactConsentCheckbox = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(
          horizontal: 20.h,
          vertical: 16.v,
        ),
        decoration: AppDecoration.fillOnPrimaryContainer.copyWith(
          borderRadius: BorderRadiusStyle.customBorderTL40,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.only(left: 4.h),
              padding: EdgeInsets.symmetric(horizontal: 32.h),
              child: Column(
                children: [
                  SizedBox(
                    width: 100.h,
                    child: Divider(),
                  ),
                  SizedBox(height: 40.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "First Name",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildFirstNameInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Middle Name",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildMiddleNameInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Last Name",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildLastNameInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nationality",
                          style: theme.textTheme.bodyMedium,
                        ),
                        CustomDropDown(
                          icon: Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.h),
                            child: CustomImageView(
                              imagePath: ImageConstant.imgArrowdownGray500,
                              height: 16.adaptSize,
                              width: 16.adaptSize,
                            ),
                          ),
                          hintText: "Choose Nationality",
                          // items: registerVM.dropdownItemList.value,
                          prefix: Container(
                            margin: EdgeInsets.only(
                              left: 16.h,
                              right: 6.h,
                            ),
                            child: CustomImageView(
                              imagePath: ImageConstant.imgFlag1,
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
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Post/Zip Code",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildZipcodeInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Address Line 1",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildAddressLineInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Address Line 2",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildAddressLineInput1(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "City ",
                          style: theme.textTheme.bodyMedium,
                        ),
                        _buildCityInput(context)
                      ],
                    ),
                  ),
                  SizedBox(height: 18.v),
                  _buildTermsConditionsCheckbox(context),
                  SizedBox(height: 12.v),
                  _buildContactConsentCheckbox(context),
                  SizedBox(height: 12.v),
                  _buildSaveButton(context),
                  SizedBox(height: 10.v),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Already have an account?",
                          style: CustomTextStyles.bodyMediumGray80001,
                        ),
                        TextSpan(
                          text: " ",
                        ),
                        TextSpan(
                          text: "Sign In",
                          style: theme.textTheme.titleSmall,
                        )
                      ],
                    ),
                    textAlign: TextAlign.left,
                  )
                ],
              ),
            ),
            SizedBox(height: 44.v)
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildFirstNameInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.firstNameInputController.value,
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
  Widget _buildMiddleNameInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.middleNameInputController.value,
      hintText: "Eg. Terrance",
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
  Widget _buildLastNameInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.lastNameInputController.value,
      hintText: "Eg. Smith",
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
  Widget _buildZipcodeInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.zipcodeInputController.value,
      hintText: "Eg. 239584",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(12.h, 14.v, 8.h, 12.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgPin111,
          height: 20.adaptSize,
          width: 20.adaptSize,
        ),
      ),
      prefixConstraints: BoxConstraints(
        maxHeight: 48.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildAddressLineInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.addressLineInputController.value,
      hintText: "Eg. Zurich Insurance center",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgPin1,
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
  Widget _buildAddressLineInput1(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.addressLineInput1Controller.value,
      hintText: "Eg. 3000B Parkaway",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgPin1,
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
  Widget _buildCityInput(BuildContext context) {
    return CustomTextFormField(
      controller: registerVM.cityInputController.value,
      hintText: "London",
      hintStyle: CustomTextStyles.bodyMediumGray500,
      textInputAction: TextInputAction.done,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(16.h, 14.v, 6.h, 14.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgPin11,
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
  Widget _buildTermsConditionsCheckbox(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Align(
        alignment: Alignment.centerLeft,
        child: CustomCheckboxButton(
          alignment: Alignment.centerLeft,
          text: "I accept the Terms and Conditions and Privacy Policy",
          isExpandedText: true,
          value: termsConditionsCheckbox,
          textStyle: CustomTextStyles.bodyMediumBlueA200,
          onChange: (value) {
            termsConditionsCheckbox = value;
          },
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildContactConsentCheckbox(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: CustomCheckboxButton(
        alignment: Alignment.centerLeft,
        text: "I agree to being contacted by email,text message and/or phone",
        isExpandedText: true,
        value: contactConsentCheckbox,
        textStyle: CustomTextStyles.bodyMediumGray500_1,
        onChange: (value) {
          contactConsentCheckbox = value;
        },
      ),
    );
  }

  /// Section Widget
  Widget _buildSaveButton(BuildContext context) {
    return CustomOutlinedButton(
      text: "Save",
      margin: EdgeInsets.only(right: 2.h),
    );
  }
}
