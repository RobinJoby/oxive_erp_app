import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as fs;
import '../../core/app_export.dart';
import '../../res/routes/routes_name.dart';
import '../../theme/custom_button_style.dart';
import '../../widgets/custom_outlined_button.dart';

class LandingOneScreen extends StatelessWidget {
  const LandingOneScreen({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: appTheme.lightBlueA400,
        body: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          decoration: BoxDecoration(
            //color: appTheme.lightBlueA400,
            image: DecorationImage(
              image: AssetImage(
                ImageConstant.imgLauncher,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 20.h,
              vertical: 118.v,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Spacer(), _buildSettingsSection(context)],
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildSettingsSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(left: 4.h),
      padding: EdgeInsets.symmetric(horizontal: 32.h),
      child: Column(
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(right: 2.h),
            child: Column(
              children: [
                Container(
                  height: 92.v,
                  width: double.maxFinite,
                  margin: EdgeInsets.symmetric(horizontal: 48.h),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                  //    Image.asset('assets/images/logo.png'),


                    ],
                  ),
                ),
                SizedBox(height: 260.v),
                CustomOutlinedButton(
                  onPressed: (){
                    Navigator.pushNamed(context, RouteName.signInScreen);
                  },
                  text: "Sign in",
                  buttonStyle: CustomButtonStyles.outlineGray,
                  buttonTextStyle: CustomTextStyles.titleMediumGray800,
                ),
                SizedBox(height: 12.v),

              ],
            ),
          )
        ],
      ),
    );
  }
}
