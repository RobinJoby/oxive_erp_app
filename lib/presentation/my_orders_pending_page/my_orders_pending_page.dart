import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'widgets/orderdetails_item_widget.dart';
import 'package:oxive/controller/neworder/neworder_view_model.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import 'package:get/get.dart';

class MyOrdersPendingPage extends StatefulWidget {
  String type;

   MyOrdersPendingPage({Key? key,required this.type})
      : super(
          key: key,
        );

  @override
  MyOrdersPendingPageState createState() => MyOrdersPendingPageState();
}

class MyOrdersPendingPageState extends State<MyOrdersPendingPage>
    with AutomaticKeepAliveClientMixin<MyOrdersPendingPage> {
  final viewlistVM = Get.put(NeworderViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();
    viewlistVM.getmyorderdata(context,false,widget.type);

  }
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  decoration: BoxDecoration(image: new DecorationImage(
                    image: ExactAssetImage('assets/images/background.png'),
                    fit: BoxFit.fitHeight,
                  ),),
                  height: MediaQuery
                      .of(context)
                      .size
                      .height,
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
    });
  }

  /// Section Widget
  Widget _buildOrderDetails(BuildContext context) {
    return Expanded(
      child: viewlistVM.myorder.value.data != null ? ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: viewlistVM.myorder.value.data!.length,
        itemBuilder: (context, index) {
          return OrderdetailsItemWidget(
            tab_id: 0,
            order_number:viewlistVM.myorder.value.data![index].order_no!,
            customer_code:viewlistVM.myorder.value.data![index].customer_code!,
            status: viewlistVM.myorder.value.data![index].status!,
            project_name: viewlistVM.myorder.value.data![index].project_name!,
            order_date: viewlistVM.myorder.value.data![index].order_date!,
            order_qty: viewlistVM.myorder.value.data![index].order_qty!.toString(),
            reconfirm_date: viewlistVM.myorder.value.data![index].reconfirm_date.toString() != "null" ? viewlistVM.myorder.value.data![index].reconfirm_date! : "",
            reconfirm_remark: viewlistVM.myorder.value.data![index].reconfirm_remark.toString(),
          );
        },
      ):
          Center(
            child: CircularGradientSpinner(
              color: Colors.blue,
              size: 50,
              strokeWidth: 5,
            ),
          ),

    );
  }
}
