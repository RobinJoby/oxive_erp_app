import 'package:flutter/material.dart';
import 'package:oxive/controller/orderinprocess/orderinprocess_view_model.dart';
import 'package:oxive/controller/trackmydelivery/trackmydelivery_view_model.dart';
import 'package:oxive/presentation/order_in_process_screen/widget/filter_order_process.dart';
import 'package:oxive/presentation/order_in_process_screen/widget/orderinprocess_item_widget.dart';
import '../../core/app_export.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'package:get/get.dart';

class OrderInProcessScreen extends StatefulWidget {
  const OrderInProcessScreen({Key? key}) : super(key: key);

  @override
  OrderInProcessScreenState createState() => OrderInProcessScreenState();
}

class OrderInProcessScreenState extends State<OrderInProcessScreen>
    with AutomaticKeepAliveClientMixin<OrderInProcessScreen> {
  final OrderIProVM = Get.put(OrderinprocessViewModel());

  @override
  void initState() {
    super.initState();
    OrderIProVM.getorderInProcess();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text('Order in Process', style: TextStyle(color: Colors.black)),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FilterOrderProcess()),
                );
              },
              icon: Icon(Icons.filter_list),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                        left: 24.h,
                        right: 24.h,
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: _buildContent(),
                          ),
                          SizedBox(height: 15.0,)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildContent() {
    if (OrderIProVM.loading.value) {
      return Center(
        child: CircularProgressIndicator(),
      );
    } else if (OrderIProVM.orderInProcess.value.data == null ||
        OrderIProVM.orderInProcess.value.data!.isEmpty) {
      return Center(
        child: Text("NO DATA FOUND"),
      );
    } else {
      return _buildDeliveryNoteList();
    }
  }

  /// Section Widget
  Widget _buildDeliveryNoteList() {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) {
        return SizedBox(height: 18.v);
      },
      itemCount: OrderIProVM.orderInProcess.value.data!.length,
      itemBuilder: (context, index) {
        final item = OrderIProVM.orderInProcess.value.data![index];
        return OrderinprocessItemWidget(
          order_id: item.order_id!,
          project_name: item.project_name!,
          ordered_date: item.ordered_date!,
          product_code: item.product_code!,
          cus_name: item.cus_name!,
          product_description: item.product_description!,
          order_qty: item.order_qty!.toString(),
          supply_qty: item.supply_qty!.toString(),
          balance_qty: item.balance_qty!.toString(),
        );
      },
    );
  }
}
