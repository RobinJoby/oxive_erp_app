import 'package:flutter/material.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable

class RfqlistItemWidget extends StatelessWidget {
  const RfqlistItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.only(
        left: 18.h,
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
          Text(
            "RFQ No: HH-RFQ-24-00594-01",
            style: CustomTextStyles.bodyMediumGray500_1,
          ),
          SizedBox(height: 16.v),
          Text(
            "Customer Name: Demo-0344",
            style: theme.textTheme.titleMedium,
          ),
          Text(
            "Project name:\nMetal Engineering Constrcution",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          Text(
            "Remarks\nNo Remarks",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 4.v),
          Text(
            "Created By:\nAdmin",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 10.v)
        ],
      ),
    );
  }
}
