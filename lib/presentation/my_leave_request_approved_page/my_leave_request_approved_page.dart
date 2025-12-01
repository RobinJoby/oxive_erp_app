import 'package:flutter/material.dart';
import '../../core/app_export.dart'; // ignore_for_file: must_be_immutable

class MyLeaveRequestApprovedPage extends StatefulWidget {
  const MyLeaveRequestApprovedPage({Key? key})
      : super(
          key: key,
        );

  @override
  MyLeaveRequestApprovedPageState createState() =>
      MyLeaveRequestApprovedPageState();
}

class MyLeaveRequestApprovedPageState extends State<MyLeaveRequestApprovedPage>
    with AutomaticKeepAliveClientMixin<MyLeaveRequestApprovedPage> {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(vertical: 6.v),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: double.maxFinite,
                margin: EdgeInsets.only(left: 28.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRequestDetailsColumn(context),
                    SizedBox(height: 6.v),
                    SizedBox(
                      height: 472.v,
                      width: double.maxFinite,
                      child: Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.imgGroupOnprimary,
                            height: 472.v,
                            width: 368.h,
                          ),
                          _buildRequestDetailsColumn1(context)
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
  Widget _buildRequestDetailsColumn(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.only(right: 28.h),
      padding: EdgeInsets.symmetric(
        horizontal: 2.h,
        vertical: 12.v,
      ),
      decoration: AppDecoration.outlineGray.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.symmetric(horizontal: 14.h),
            child: _buildRequestIdRow(
              context,
              requestidOne: "Request ID: 2400234",
              approvedTwo: "Approved",
            ),
          ),
          SizedBox(
            width: double.maxFinite,
            child: Divider(),
          ),
          SizedBox(height: 22.v),
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(
              left: 12.h,
              right: 28.h,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Leave Type",
                              style: CustomTextStyles.bodyMediumGray500,
                            ),
                            TextSpan(
                              text: " STAFF ANNUAL LEAVE WITH PAY",
                              style: CustomTextStyles.bodyLargeErrorContainer,
                            )
                          ],
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 10.v),
                      Text(
                        "Requested Duration:\n20, March 2024 to 12, April 2024",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          height: 1.29,
                        ),
                      ),
                      SizedBox(height: 10.v),
                      Text(
                        "Approved Duration:\n20, March 2024 to 12, April 2024",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          height: 1.29,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 20.h),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    width: 50.h,
                    child: Column(
                      children: [
                        Text(
                          "In Days\n8",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            height: 1.29,
                          ),
                        ),
                        SizedBox(height: 14.v),
                        Text(
                          "In Days\n8",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            height: 1.29,
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 4.v)
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildRequestDetailsColumn1(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(
          top: 10.v,
          right: 28.h,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 2.h,
          vertical: 12.v,
        ),
        decoration: AppDecoration.outlineGray.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.symmetric(horizontal: 14.h),
              child: _buildRequestIdRow(
                context,
                requestidOne: "Request ID: 2400234",
                approvedTwo: "Approved",
              ),
            ),
            SizedBox(
              width: double.maxFinite,
              child: Divider(),
            ),
            SizedBox(height: 22.v),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 12.h),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Leave Type",
                        style: CustomTextStyles.bodyMediumGray500,
                      ),
                      TextSpan(
                        text: " STAFF ANNUAL LEAVE WITH PAY",
                        style: CustomTextStyles.bodyLargeErrorContainer,
                      )
                    ],
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
            SizedBox(height: 10.v),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.only(
                left: 12.h,
                right: 28.h,
              ),
              child: _buildApprovedDurationRow(
                context,
                approvedThree:
                    "Requested Duration:\n20, March 2024 to 12, April 2024",
                duration: "In Days\n8",
              ),
            ),
            SizedBox(height: 10.v),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.only(
                left: 12.h,
                right: 28.h,
              ),
              child: _buildApprovedDurationRow(
                context,
                approvedThree:
                    "Approved Duration:\n20, March 2024 to 12, April 2024",
                duration: "In Days\n8",
              ),
            ),
            SizedBox(height: 2.v)
          ],
        ),
      ),
    );
  }

  /// Common widget
  Widget _buildApprovedDurationRow(
    BuildContext context, {
    required String approvedThree,
    required String duration,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 214.h,
          child: Text(
            approvedThree,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: appTheme.gray700,
              height: 1.29,
            ),
          ),
        ),
        SizedBox(
          width: 50.h,
          child: Text(
            duration,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: appTheme.gray700,
              height: 1.29,
            ),
          ),
        )
      ],
    );
  }

  /// Common widget
  Widget _buildRequestIdRow(
    BuildContext context, {
    required String requestidOne,
    required String approvedTwo,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          requestidOne,
          style: CustomTextStyles.bodyMediumGray500_1.copyWith(
            color: appTheme.gray500,
          ),
        ),
        Text(
          approvedTwo,
          style: CustomTextStyles.bodyMediumGreenA700.copyWith(
            color: appTheme.greenA700,
          ),
        )
      ],
    );
  }
}
