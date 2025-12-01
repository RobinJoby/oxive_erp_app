import 'package:flutter/material.dart';
import 'package:oxive/controller/trackmydelivery/trackmydelivery_view_model.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeliverynotelistItemWidget extends StatefulWidget {
  String dn_no,truck_no,dn_date,project_name,product_code,product_description,station_name,deliver_qty,truck_name,truck_driver,driver_code,plate_number,car_track_id ;

   DeliverynotelistItemWidget({
    Key? key,
    required this.dn_no,
    required this.truck_no,
    required this.dn_date,
    required this.project_name,
    required this.product_code,
    required this.product_description,
    required this.station_name,
    required this.deliver_qty,
    required this.truck_name,
    required this.truck_driver,
    required this.driver_code,
    required this.plate_number,
    required this.car_track_id
  }) : super(key: key);

  @override
  State<DeliverynotelistItemWidget> createState() => _DeliverynotelistItemWidgetState();
}

class _DeliverynotelistItemWidgetState extends State<DeliverynotelistItemWidget> {
  final trackVM = Get.put(TrackmydeliveryViewModel());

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
                    "DN No: " + widget.dn_no,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      height: 1.29,
                    ),
                  ),
                ),
                Container(
                  // margin: EdgeInsets.only(right: 68.h),
                  child: Text(
                    "Dn Date:" + widget.dn_date,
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
            "Truck No: " + widget.truck_no,
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(height: 5.v),
          Text(
            "Station Name   :  " + widget.station_name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Project Name   :  " + widget.project_name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Product Code  :  " + widget.product_code,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Product Name :  " + widget.product_description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Delivery Qty     :  " + widget.deliver_qty,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Plate Number     :  " + widget.plate_number,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Car Track ID     :  " + widget.car_track_id,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Driver Code     :  " + widget.driver_code,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Truck Driver     :  " + widget.truck_driver,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          )
        ],
      ),
    );
  }
}
