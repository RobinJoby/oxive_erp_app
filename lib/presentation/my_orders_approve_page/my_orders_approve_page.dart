import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'package:oxive/presentation/my_orders_approve_page/widgets/orderdetails_item_widget.dart';

class MyOrdersPendingPage extends StatefulWidget {
  const MyOrdersPendingPage({Key? key})
      : super(
    key: key,
  );

  @override
  MyOrdersPendingPageState createState() => MyOrdersPendingPageState();
}

class MyOrdersPendingPageState extends State<MyOrdersPendingPage>
    with AutomaticKeepAliveClientMixin<MyOrdersPendingPage> {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                decoration: BoxDecoration(image:  new DecorationImage(
                  image: ExactAssetImage('assets/images/background.png'),
                  fit: BoxFit.fitHeight,
                ),),
                height:MediaQuery.of(context).size.height,
                width: double.maxFinite,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [

                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 24.h,
                          right: 20.h,
                        ),
                        child: Row(
                          children: [_buildOrderDetails(context)],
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
    );
  }

  /// Section Widget
  Widget _buildOrderDetails(BuildContext context) {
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
          return OrderdetailsItemWidget();
        },
      ),
    );
  }
}
