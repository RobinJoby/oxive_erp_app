import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oxive/controller/reset_password/reset_pwd_controller.dart';
import '../../widgets/custom_text_form_field.dart';
import '../../theme/custom_button_style.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../core/app_export.dart';

class ResetPassword extends StatefulWidget {
  ResetPassword({Key? key}) : super(key: key);

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  final resetPwdVM = Get.put(ResetPwdController());

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      _buildEmailInput(context),
                      SizedBox(height: 14),
                      _buildOldPasswordInput(context),
                      SizedBox(height: 14),
                      _buildNewPasswordInput(context),
                      SizedBox(height: 14),
                      _buildResetPasswordButton(context),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enter Username'),
          SizedBox(height: 10),
          CustomTextFormField(
            controller: resetPwdVM.emailInputController.value,
            hintText: "Enter your username",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            textInputType: TextInputType.emailAddress,
            prefix: Container(
              margin: EdgeInsets.fromLTRB(14, 12, 10, 12),
              child: CustomImageView(
                imagePath: ImageConstant.imgNavProfile,
                height: 22,
                width: 22,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please fill the field';
              }
              return null;
            },
            prefixConstraints: BoxConstraints(
              maxHeight: 48,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOldPasswordInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enter Old Password'),
          SizedBox(height: 10),
          CustomTextFormField(
            controller: resetPwdVM.passwordInputController.value,
            hintText: "Enter Password",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            textInputAction: TextInputAction.done,
            textInputType: TextInputType.visiblePassword,
            prefix: Container(
              margin: EdgeInsets.fromLTRB(14, 14, 8, 12),
              child: CustomImageView(
                imagePath: ImageConstant.imgTrophy,
                height: 22,
                width: 22,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please fill the field';
              }
              return null;
            },
            prefixConstraints: BoxConstraints(
              maxHeight: 48,
            ),
            obscureText: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNewPasswordInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enter New Password'),
          SizedBox(height: 10),
          CustomTextFormField(
            controller: resetPwdVM.newpasswordInputController.value,
            hintText: "Enter Password",
            hintStyle: CustomTextStyles.bodyMediumGray500,
            textInputAction: TextInputAction.done,
            textInputType: TextInputType.visiblePassword,
            prefix: Container(
              margin: EdgeInsets.fromLTRB(14, 14, 8, 12),
              child: CustomImageView(
                imagePath: ImageConstant.imgTrophy,
                height: 22,
                width: 22,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please fill the field';
              }
              return null;
            },
            prefixConstraints: BoxConstraints(
              maxHeight: 48,
            ),
            obscureText: true,
          ),
        ],
      ),
    );
  }

  Widget _buildResetPasswordButton(BuildContext context) {
    return CustomOutlinedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          resetPwdVM.resetpwdApi(context);
        }
      },
      buttonStyle: CustomButtonStyles.none,
      decoration: BoxDecoration(
        color: Color(0xff1c4584),
        borderRadius: BorderRadius.circular(8.0),
      ),
      text: "Reset Password",
      margin: EdgeInsets.only(right: 16.0),
    );
  }
}
