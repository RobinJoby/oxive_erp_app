import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../widgets/custom_outlined_button.dart';
import '../../widgets/custom_text_form_field.dart'; // ignore_for_file: must_be_immutable

// ignore_for_file: must_be_immutable
class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({Key? key})
      : super(
          key: key,
        );

  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appTheme.lightBlueA400,
        resizeToAvoidBottomInset: false,
        body: Column(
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
                        _buildForgotPasswordColumn(context),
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
                                  CustomElevatedButton(
                                    width: 248.h,
                                    text: "Get Started",
                                    margin: EdgeInsets.only(bottom: 128.v),
                                    alignment: Alignment.bottomCenter,
                                  )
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
                            decoration:
                                AppDecoration.outlineErrorContainer.copyWith(
                              borderRadius: BorderRadiusStyle.customBorderTL40,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.maxFinite,
                                    margin: EdgeInsets.only(left: 4.h),
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 26.h),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: SizedBox(
                                            width: 100.h,
                                            child: Divider(),
                                          ),
                                        ),
                                        SizedBox(height: 50.v),
                                        Padding(
                                          padding: EdgeInsets.only(left: 14.h),
                                          child: Text(
                                            "Forgot Password ?",
                                            style: theme.textTheme.titleLarge,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(left: 14.h),
                                          child: Text(
                                            "Enter your email below to receive your \nPassword reset instructions",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: CustomTextStyles
                                                .bodyMediumGray400
                                                .copyWith(
                                              height: 1.57,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 22.v),
                                        Container(
                                          width: double.maxFinite,
                                          margin: EdgeInsets.only(left: 14.h),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Email ",
                                                style:
                                                    theme.textTheme.bodyMedium,
                                              ),
                                              SizedBox(height: 8.v),
                                              CustomTextFormField(
                                                controller: emailController,
                                                hintText: "Eg. abc@gmail.com",
                                                textInputAction:
                                                    TextInputAction.done,
                                                prefix: Container(
                                                  margin: EdgeInsets.fromLTRB(
                                                      16.h, 14.v, 6.h, 14.v),
                                                  child: CustomImageView(
                                                    imagePath:
                                                        ImageConstant.imgLock,
                                                    height: 18.adaptSize,
                                                    width: 18.adaptSize,
                                                  ),
                                                ),
                                                prefixConstraints:
                                                    BoxConstraints(
                                                  maxHeight: 48.v,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 32.v),
                                        CustomOutlinedButton(
                                          onPressed: (){
                                            Navigator.pushNamed(context, RouteName.signInScreen);
                                          },
                                          decoration: BoxDecoration(
                                            color: Color(0xff1c4584),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          text: "Send Email",
                                          margin: EdgeInsets.only(left: 14.h),
                                        ),
                                        Spacer(),
                                        Align(
                                          alignment: Alignment.center,
                                          child: InkWell(
                                            onTap: (){
                                              Navigator.pushNamed(context, RouteName.signInScreen);
                                            },
                                            child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      "Already have an account?",
                                                  style: CustomTextStyles
                                                      .bodyMediumGray80001,
                                                ),
                                                TextSpan(
                                                  text: " ",
                                                ),
                                                 TextSpan(
                                                    text: "Sign In",
                                                    style: theme
                                                        .textTheme.titleSmall,
                                                  ),


                                              ],
                                            ),
                                            textAlign: TextAlign.left,
                                          ), ),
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
    );
  }

  /// Section Widget
  Widget _buildForgotPasswordColumn(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(left: 4.h),
      padding: EdgeInsets.only(left: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Forgot Password",
            style: theme.textTheme.headlineLarge,
          )
        ],
      ),
    );
  }
}
