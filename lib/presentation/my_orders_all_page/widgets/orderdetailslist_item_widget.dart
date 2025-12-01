import 'package:flutter/material.dart';
import 'package:oxive/controller/neworder/neworder_view_model.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable
import 'package:get/get.dart';


class OrderdetailslistItemWidget extends StatefulWidget {
  const OrderdetailslistItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  State<OrderdetailslistItemWidget> createState() => _OrderdetailslistItemWidgetState();
}

class _OrderdetailslistItemWidgetState extends State<OrderdetailslistItemWidget> {


  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(
        horizontal: 16.h,
        vertical: 10.v,
      ),
      decoration: AppDecoration.outlineGray80028.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order ID: 100663",
                  style: CustomTextStyles.bodyMediumGray500,
                ),
                Text(
                  "Pending",
                  style: CustomTextStyles.bodyMediumOnError,
                )
              ],
            ),
          ),
          SizedBox(height: 10.v),
          Text(
            "Project Demo - 2024",
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(height: 10.v),
          SizedBox(
            width: double.maxFinite,
            child: Row(
              children: [
                SizedBox(
                  width: 104.h,
                  child: Text(
                    "Ordered On: \n20, March 2024",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      height: 1.29,
                    ),
                  ),
                ),
                Container(
                  width: 70.h,
                  margin: EdgeInsets.only(left: 28.h),
                  child: Text(
                    "Order Qty: \n2.0",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      height: 1.29,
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
}
