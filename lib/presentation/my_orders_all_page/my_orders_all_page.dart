import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'widgets/orderdetailslist_item_widget.dart'; // ignore_for_file: must_be_immutable

class MyOrdersAllPage extends StatefulWidget {
  const MyOrdersAllPage({Key? key})
      : super(
          key: key,
        );

  @override
  MyOrdersAllPageState createState() => MyOrdersAllPageState();
}

class MyOrdersAllPageState extends State<MyOrdersAllPage>
    with AutomaticKeepAliveClientMixin<MyOrdersAllPage> {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  height: 698.v,
                  width: double.maxFinite,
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
                        width: 368.h,
                        margin: EdgeInsets.only(bottom: 6.v),
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 24.h,
                            right: 20.h,
                          ),
                          child: Row(
                            children: [_buildOrderDetailsList(context)],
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
    );
  }

  /// Section Widget
  Widget _buildOrderDetailsList(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: 4,
        itemBuilder: (context, index) {
          return OrderdetailslistItemWidget();
        },
      ),
    );
  }
}
