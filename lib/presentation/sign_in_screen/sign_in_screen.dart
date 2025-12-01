import 'package:flutter/material.dart';
import 'package:oxive/theme/custom_button_style.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/custom_checkbox_button.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:oxive/controller/login/login_view_model.dart';


class SignInScreen extends StatelessWidget {
  SignInScreen({Key? key})
      : super(
          key: key,
        );

  final loginVM = Get.put(LoginViewModel()) ;

  bool rememberMeCheckbox = false;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.lightBlueA400,
      resizeToAvoidBottomInset: false,
      body: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(

          child: SizedBox(
            height: SizeUtils.height,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: double.maxFinite,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [

                        Container(
                          width: double.maxFinite,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.h,
                            vertical: 22.v,
                          ),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                ImageConstant.imgGroup91,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: 30,),
                              _buildSigninColumn(context),
                              SizedBox(height: 776.v)
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 680.v,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    height: 466.v,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        CustomImageView(
                                          imagePath: ImageConstant.imgAsset41,
                                          height: 466.v,
                                          width: double.maxFinite,
                                        ),
                                        _buildGetStartedButton(context)
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.maxFinite,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.h,
                                    vertical: 16.v,
                                  ),
                                  decoration: AppDecoration
                                      .outlineErrorContainer
                                      .copyWith(
                                    borderRadius:
                                    BorderRadiusStyle.customBorderTL40,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          width: double.maxFinite,
                                          margin: EdgeInsets.only(left: 4.h),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 22.h),
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                width: 100.h,
                                                child: Divider(),
                                              ),
                                              SizedBox(height: 46.v),
                                              _buildEmailInput(context),
                                              SizedBox(height: 20.v),
                                              _buildPasswordInput(context),
                                              SizedBox(height: 10.v),
                                              InkWell(
                                                onTap: (){

                                                    Navigator.pushNamed(context, RouteName.forgotPasswordScreen);
                                                },
                                                child: Align(
                                                  alignment:
                                                  Alignment.centerRight,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 4.h),
                                                    child: Text(
                                                      "Forgot Password?",
                                                      style: theme
                                                          .textTheme.bodyMedium!
                                                          .copyWith(
                                                        decoration:
                                                        TextDecoration
                                                            .underline,
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                              ),

                                              SizedBox(height: 6.v),
                                              _buildSigninButton(context),
                                              SizedBox(height: 8.v),
                                              _buildRememberMeCheckbox(
                                                  context),
                                              Spacer(),
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                      "Don’t have an account?",
                                                      style: CustomTextStyles
                                                          .bodyMediumGray80001,
                                                    ),
                                                    TextSpan(
                                                      text: " ",
                                                    ),
                                                    TextSpan(
                                                      text: "Sign up",
                                                      style: theme.textTheme
                                                          .titleSmall,
                                                    )
                                                  ],
                                                ),
                                                textAlign: TextAlign.left,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 30.v)
                                    ],
                                  ),
                                )
                              ],
                            ),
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
    );
  }

  /// Section Widget
  Widget _buildSigninColumn(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(left: 4.h),
      padding: EdgeInsets.only(left: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Sign In",
            style: theme.textTheme.headlineLarge,
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildGetStartedButton(BuildContext context) {
    return CustomElevatedButton(
      width: 248.h,
      text: "Get Started",
      margin: EdgeInsets.only(bottom: 128.v),
      alignment: Alignment.bottomCenter,
    );
  }

  /// Section Widget
  Widget _buildEmailInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.h),
      child: CustomTextFormField(
        controller: loginVM.emailInputController.value,
        hintText: "Enter your username",
        hintStyle: CustomTextStyles.bodyMediumGray500,
        textInputType: TextInputType.emailAddress,
        prefix: Container(
          margin: EdgeInsets.fromLTRB(14.h, 12.v, 10.h, 12.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgNavProfile,
            height: 22.adaptSize,
            width: 22.adaptSize,
          ),
        ),
        prefixConstraints: BoxConstraints(
          maxHeight: 48.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildPasswordInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 4.h),
      child: CustomTextFormField(
        controller: loginVM.passwordInputController.value,
        hintText: "Password",
        hintStyle: CustomTextStyles.bodyMediumGray500,
        textInputAction: TextInputAction.done,
        textInputType: TextInputType.visiblePassword,
        prefix: Container(
          margin: EdgeInsets.fromLTRB(14.h, 14.v, 8.h, 12.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgTrophy,
            height: 22.adaptSize,
            width: 22.adaptSize,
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
  Widget _buildSigninButton(BuildContext context) {
    return CustomOutlinedButton(
      onPressed: (){
       // Navigator.pushNamed(context, AppRoutes.dashboardContainerScreen);

        loginVM.loginApi(context);

      },
      buttonStyle: CustomButtonStyles.none,
      decoration: BoxDecoration(
          color: Color(0xff1c4584),
        borderRadius: BorderRadius.circular(8.0),
      ),
      text: "Sign in",
      margin: EdgeInsets.only(right: 4.h),
    );
  }

  /// Section Widget
  Widget _buildRememberMeCheckbox(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 10.h),
        child: CustomCheckboxButton(
          alignment: Alignment.centerLeft,
          text: "Remember Me",
          value: rememberMeCheckbox,
          onChange: (value) {
            rememberMeCheckbox = value;
          },
        ),
      ),
    );
  }
}
