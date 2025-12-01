import 'package:flutter/material.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable

class UserdashboardgridItemWidget extends StatelessWidget {
  const UserdashboardgridItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.only(
        left: 8.h,
        top: 12.v,
        bottom: 12.v,
      ),
      decoration: AppDecoration.outlineGray.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 6.h),
            child: Text(
              "New\nOrder",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyLarge!.copyWith(
                height: 1.13,
              ),
            ),
          ),
          SizedBox(height: 16.v),
          CustomImageView(
            imagePath: ImageConstant.imgGroup,
            height: 50.v,
            width: 58.h,
            alignment: Alignment.centerRight,
          )
        ],
      ),
    );
  }
}
