import 'package:flutter/material.dart';
import 'package:oxive/controller/orderinprocess/orderinprocess_view_model.dart';
import 'package:oxive/presentation/order_in_process_delivery_note_screen/order_in_process_delivery_note_screen.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderinprocessItemWidget extends StatefulWidget {
  String order_id, project_name, ordered_date, product_code, cus_name, product_description, order_qty, supply_qty, balance_qty;

  OrderinprocessItemWidget({
    Key? key,
    required this.order_id,
    required this.project_name,
    required this.ordered_date,
    required this.product_code,
    required this.cus_name,
    required this.product_description,
    required this.order_qty,
    required this.supply_qty,
    required this.balance_qty
  }) : super(key: key);

  @override
  State<OrderinprocessItemWidget> createState() => _OrderinprocessItemWidgetState();
}

class _OrderinprocessItemWidgetState extends State<OrderinprocessItemWidget> {
  final OrderIProVM = Get.put(OrderinprocessViewModel());

  @override
  void initState() {
    super.initState();
    getuserinfo();
  }

  void getuserinfo() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(OrderInProcessDeliveryNoteScreen(order_id: widget.order_id));
      },
      child: Container(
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
          children: [
            SizedBox(
              width: double.maxFinite,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Text(
                      "Order ID:  " + widget.order_id,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  ),
                  Container(
                    child: Text(
                      "Date:  " + widget.ordered_date,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        height: 1.29,
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 8.v),
            Text(
              "Project:  " + widget.project_name,
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8.v),
            Text(
              "Customer          : " + widget.cus_name,
              style: theme.textTheme.bodyMedium!.copyWith(
                height: 1.29,
              ),
            ),
            SizedBox(height: 4.v),
            Text(
              "Product Name  : " + widget.product_description,
              style: theme.textTheme.bodyMedium!.copyWith(
                height: 1.29,
              ),
            ),
            SizedBox(height: 4.v),
            Text(
              "Product Code   : " + widget.product_code,
              style: theme.textTheme.bodyMedium!.copyWith(
                height: 1.29,
              ),
            ),
            SizedBox(height: 4.v),
            Text(
              "Ordered Qty      : " + widget.order_qty,
              style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),
            ),
            SizedBox(height: 4.v),
            Text(
              "Supplied Qty     : " + widget.supply_qty,
              style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),
            ),
            SizedBox(height: 4.v),
            Text(
              "Balance Qty      : " + widget.balance_qty,
              style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),
            ),
            SizedBox(height: 4.v),
          ],
        ),
      ),
    );
  }
}
