import 'package:flutter/material.dart';
import '../../core/app_export.dart'; // ignore_for_file: must_be_immutable

class MyLeaveRequestRejectedPage extends StatefulWidget {
  const MyLeaveRequestRejectedPage({Key? key})
      : super(
          key: key,
        );

  @override
  MyLeaveRequestRejectedPageState createState() =>
      MyLeaveRequestRejectedPageState();
}

class MyLeaveRequestRejectedPageState extends State<MyLeaveRequestRejectedPage>
    with AutomaticKeepAliveClientMixin<MyLeaveRequestRejectedPage> {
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
              SizedBox(
                height: 692.v,
                width: double.maxFinite,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgGroupOnprimary,
                      height: 472.v,
                      width: 368.h,
                    ),
                    _buildLeaveRequestsOverview(context)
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
  Widget _buildLeaveRequestsOverview(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 20.h),
        padding: EdgeInsets.symmetric(horizontal: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.maxFinite,
              child: _buildLeaveRequestDetails(
                context,
                requestidOne: "Request ID: 2400234",
                rejectedOne: "Rejected",
                price: "Leave Type STAFF ANNUAL LEAVE WITH PAY",
                requestedOne:
                    "Requested Duration:\n20, March 2024 to 12, April 2024",
                duration: "In Days\n8",
                reasonalready: "Reason:\nAlready Paid leave exeeded",
              ),
            ),
            SizedBox(height: 18.v),
            SizedBox(
              width: double.maxFinite,
              child: _buildLeaveRequestDetails(
                context,
                requestidOne: "Request ID: 2400234",
                rejectedOne: "Rejected",
                price: "Leave Type STAFF ANNUAL LEAVE WITH PAY",
                requestedOne:
                    "Requested Duration:\n20, March 2024 to 12, April 2024",
                duration: "In Days\n8",
                reasonalready: "Reason:\nAlready Paid leave exeeded",
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Common widget
  Widget _buildLeaveRequestDetails(
    BuildContext context, {
    required String requestidOne,
    required String rejectedOne,
    required String price,
    required String requestedOne,
    required String duration,
    required String reasonalready,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 2.h,
        vertical: 12.v,
      ),
      decoration: AppDecoration.outlineGray.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(left: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  requestidOne,
                  style: CustomTextStyles.bodyMediumGray500_1.copyWith(
                    color: appTheme.gray500,
                  ),
                ),
                Text(
                  rejectedOne,
                  style: CustomTextStyles.bodyMediumRedA700.copyWith(
                    color: appTheme.redA700,
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            width: double.maxFinite,
            child: Divider(),
          ),
          SizedBox(height: 22.v),
          Padding(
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
          SizedBox(height: 10.v),
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(left: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 214.h,
                  child: Text(
                    requestedOne,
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
            ),
          ),
          SizedBox(height: 10.v),
          Padding(
            padding: EdgeInsets.only(left: 12.h),
            child: Text(
              reasonalready,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: appTheme.gray700,
                height: 1.29,
              ),
            ),
          ),
          SizedBox(height: 4.v)
        ],
      ),
    );
  }
}
