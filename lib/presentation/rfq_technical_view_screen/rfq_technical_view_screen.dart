import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'widgets/rfqlist_item_widget.dart';

class RfqTechnicalViewScreen extends StatelessWidget {
  const RfqTechnicalViewScreen({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.whiteA700,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                children: [_buildAppBar(context), SizedBox(height: 98.v)],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  height: 874.v,
                  margin: EdgeInsets.only(left: 20.h),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgEllipse93,
                        height: 506.v,
                        width: 272.h,
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgGroupOnprimary,
                        height: 472.v,
                        width: double.maxFinite,
                        alignment: Alignment.bottomLeft,
                        margin: EdgeInsets.only(
                          left: 38.h,
                          bottom: 58.v,
                        ),
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Container(
                          width: double.maxFinite,
                          margin: EdgeInsets.only(right: 20.h),
                          padding: EdgeInsets.symmetric(horizontal: 6.h),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "RFQ Technical View",
                                style:
                                    CustomTextStyles.bodyLargeOnErrorContainer,
                              ),
                              SizedBox(height: 28.v),
                              _buildRfqList(context)
                            ],
                          ),
                        ),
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
        imagePath: ImageConstant.imgArrowDownOnerrorcontainer,
        margin: EdgeInsets.only(left: 29.h),
      ),
    );
  }

  /// Section Widget
  Widget _buildRfqList(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: 3,
        itemBuilder: (context, index) {
          return RfqlistItemWidget();
        },
      ),
    );
  }
}
