import 'package:flutter/material.dart';
import 'package:oxive/controller/deliverynoteaccept/deliveryaccept_view_model.dart';
import 'package:oxive/presentation/delivery_note_screen/widget/delivery_note_item_widget.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class DeliveryNoteScreen extends StatefulWidget {
  const DeliveryNoteScreen({Key? key}) : super(key: key);

  @override
  DeliveryNoteScreenState createState() => DeliveryNoteScreenState();
}

class DeliveryNoteScreenState extends State<DeliveryNoteScreen>
    with AutomaticKeepAliveClientMixin<DeliveryNoteScreen> {

  final deliveryVM = Get.put(DeliveryacceptViewModel());

  @override
  void initState() {
    super.initState();
    deliveryVM.getdeliverynoteaccept(context,false);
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
          title: Text('Delivery Note', style: TextStyle(color: Colors.black)),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDeliveryNoteList(context),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  /// Section Widget
  Widget _buildDeliveryNoteList(BuildContext context) {
    return Expanded(
      child: deliveryVM.deliverynoteaccept.value.data != null
          ? ListView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 16.v),
        itemCount: deliveryVM.deliverynoteaccept.value.data!.length,
        itemBuilder: (context, index) {
          var note = deliveryVM.deliverynoteaccept.value.data![index];
          return DeliveryNoteItemWidget(
            dn_no: note.dn_no!,
            project_name: note.project_name!,
            dn_date: note.dn_date!,
            station_name: note.station_name!,
            product_description: note.product_description!,
            deliver_qty: note.deliver_qty!.toString(),
            url:note.url!,
            finyearId:note.finyrID!.toString(),
          );
        },
      )
          : Center(
        child: CircularGradientSpinner(
          color: Colors.blue,
          size: 50,
          strokeWidth: 5,
        ),
      ),
    );
  }
}
