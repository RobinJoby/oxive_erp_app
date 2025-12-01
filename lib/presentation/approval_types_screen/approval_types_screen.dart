import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class ApprovalTypesScreen extends StatelessWidget {
  const ApprovalTypesScreen({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.whiteA700,
        body: Column(
          children: [
            _buildMainStack(context),
            SizedBox(
              width: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.v),
                  _buildRfqColumn(context),
                  SizedBox(height: 10.v),
                  Container(
                    height: 492.v,
                    width: double.maxFinite,
                    margin: EdgeInsets.only(left: 20.h),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.imgEllipse93,
                          height: 454.v,
                          width: 272.h,
                        ),
                        CustomImageView(
                          imagePath: ImageConstant.imgGroupOnprimary,
                          height: 472.v,
                          width: double.maxFinite,
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.only(left: 38.h),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(right: 20.h),
                            child: _buildQuotationVerificationRow(
                              context,
                              quotationOne: "Quotation Approval View",
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: 66.v,
                              right: 20.h,
                            ),
                            child: _buildQuotationVerificationRow(
                              context,
                              quotationOne: "Quotation Verification View",
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: 134.v,
                              right: 20.h,
                            ),
                            child: _buildQuotationVerificationRow(
                              context,
                              quotationOne: "Contract Live Approved",
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(right: 20.h),
                            child: _buildQuotationVerificationRow(
                              context,
                              quotationOne: "Bank Payment Voucher Approval",
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildMainStack(BuildContext context) {
    return SizedBox(
      height: 184.v,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.bottomCenter,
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomAppBar(
                    leadingWidth: 53.h,
                    leading: AppbarLeadingImage(
                      imagePath: ImageConstant.imgArrowDownOnerrorcontainer,
                      margin: EdgeInsets.only(left: 29.h),
                    ),
                  ),
                  SizedBox(height: 30.v),
                  Padding(
                    padding: EdgeInsets.only(right: 2.h),
                    child: Text(
                      "Approval Types",
                      style: CustomTextStyles.bodyLargeOnErrorContainer,
                    ),
                  ),
                  SizedBox(height: 38.v)
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 20.h,
              right: 36.h,
            ),
            child: _buildRfqSalesRow(
              context,
              rfqsales: "Product Master Approve",
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildRfqColumn(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            children: [
              Container(
                width: double.maxFinite,
                margin: EdgeInsets.only(right: 14.h),
                child: _buildRfqSalesRow(
                  context,
                  rfqsales: "RFQ Sales Approval",
                ),
              ),
              SizedBox(height: 10.v),
              Container(
                width: double.maxFinite,
                margin: EdgeInsets.only(right: 14.h),
                child: _buildRfqSalesRow(
                  context,
                  rfqsales: "RFQ Technical View",
                ),
              ),
              SizedBox(height: 10.v),
              Container(
                width: double.maxFinite,
                margin: EdgeInsets.only(right: 14.h),
                child: _buildRfqSalesRow(
                  context,
                  rfqsales: "RFQ Technical Approval View",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// Common widget
  Widget _buildRfqSalesRow(
    BuildContext context, {
    required String rfqsales,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.h,
        vertical: 12.v,
      ),
      decoration: AppDecoration.outlineGrayB.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              rfqsales,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: appTheme.gray700,
              ),
            ),
          ),
          CustomImageView(
            imagePath: ImageConstant.imgArrowLeft,
            height: 24.adaptSize,
            width: 24.adaptSize,
            margin: EdgeInsets.only(right: 4.h),
          )
        ],
      ),
    );
  }

  /// Common widget
  Widget _buildQuotationVerificationRow(
    BuildContext context, {
    required String quotationOne,
  }) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.h,
              vertical: 14.v,
            ),
            decoration: AppDecoration.outlineGrayB.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  quotationOne,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: appTheme.gray700,
                  ),
                ),
                CustomImageView(
                  imagePath: ImageConstant.imgArrowLeft,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                  margin: EdgeInsets.only(right: 4.h),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
