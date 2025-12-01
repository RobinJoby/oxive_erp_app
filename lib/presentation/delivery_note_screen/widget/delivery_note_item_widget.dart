import 'package:flutter/material.dart';
import 'package:oxive/controller/deliverynoteaccept/deliveryaccept_view_model.dart';
import 'package:oxive/presentation/delivery_note_screen/widget/pdfdwnAccept.dart';
import 'package:oxive/res/routes/routes_name.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:oxive/presentation/delivery_note_accept_form_screen/delivery_note_accept_form_screen.dart';

class DeliveryNoteItemWidget extends StatefulWidget {
  final String dn_no, project_name, dn_date, station_name, product_description, deliver_qty,url,finyearId;

   DeliveryNoteItemWidget({
    Key? key,
    required this.dn_no,
    required this.project_name,
    required this.dn_date,
    required this.station_name,
    required this.product_description,
    required this.deliver_qty,
    required this.url,
    required this.finyearId
  }) : super(key: key);

  @override
  State<DeliveryNoteItemWidget> createState() => _DeliveryNoteItemWidgetState();
}

class _DeliveryNoteItemWidgetState extends State<DeliveryNoteItemWidget> {
  final dvynoteVM = Get.put(DeliveryacceptViewModel());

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
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      margin: EdgeInsets.only(bottom: 16.v),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.h),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "DN No: " + widget.dn_no,
                style: theme.textTheme.bodyMedium!.copyWith(
                  height: 1.29,
                ),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Pdfdwnaccept(
                          title: 'PDF Download',
                          pdfUrl: 'http://oxive.fortiddns.com:5050/' + widget.url,)
                      ),
                    );
                  },
                  icon: Icon(Icons.download_rounded, size: 24.h, color: Colors.grey)
              ),
            ],
          ),
          Text(
            "Project Name: " + widget.project_name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.h,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Dn Date:\n" + widget.dn_date,
                style: theme.textTheme.bodyMedium!.copyWith(
                  height: 1.29,
                ),
              ),
              Text(
                "Product Code:\n" + widget.station_name,
                style: theme.textTheme.bodyMedium!.copyWith(
                  height: 1.29,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.v),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 150.h,
                child: Text(
                  "Product Name:\n" + widget.product_description,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    height: 1.29,
                  ),
                ),
              ),
              Container(
                width: 95.h,
                child: Text(
                  "Delivery Qty:\n" + widget.deliver_qty,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    height: 1.29,
                  ),
                ),
              ),

            ],
          ),
          SizedBox(height: 16.v),

          // Accept Button
          Center(
            child: SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => DeliveryNoteAcceptFormScreen(dn_number: widget.dn_no,project: widget.project_name,finyearId: widget.finyearId)));
                //  Navigator.pushNamed(context, RouteName.deliveryNoteAcceptScreen);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.h),
                  ),
                ),
                child: Text(
                  "Accept",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.h,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
