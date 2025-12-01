import 'package:flutter/material.dart';
import 'package:oxive/controller/trackmydelivery/trackmydelivery_view_model.dart';
import '../../core/app_export.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../res/routes/routes_name.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../track_my_delivery_map_screen/track_my_delivery_map_screen.dart';
import 'widgets/deliverynotelist_item_widget.dart';
import 'package:get/get.dart';

class TrackMyDeliveryScreen extends StatefulWidget {
  const TrackMyDeliveryScreen({Key? key})
      : super(
          key: key,
        );

  @override
  TrackMyDeliveryScreenState createState() => TrackMyDeliveryScreenState();
}

class TrackMyDeliveryScreenState extends State<TrackMyDeliveryScreen>
    with AutomaticKeepAliveClientMixin<TrackMyDeliveryScreen> {

  final trackVM = Get.put(TrackmydeliveryViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();
    trackVM.gettrackmydelivery();

  }
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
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
          title: Text('Track My Delivery', style: TextStyle(color: Colors.black)),
        ),
        body:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child:   Container(
                    padding: EdgeInsets.only(
                      left: 24.h,
                      right: 24.h,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildContent(),
                        )
                      ],
                    ),
                  )
            )
          ],
        ),
      );
    });
  }

  Widget _buildContent() {
    if (trackVM.loading.value) {
      return Center(
        child: CircularProgressIndicator(),
      );
    } else if (trackVM.trackmydelivery.value.data == null || trackVM.trackmydelivery.value.data!.isEmpty) {
      return Center(
        child: Text("NO DATA FOUND"),
      );
    } else {
      return _buildDeliveryNoteList(context);
    }
  }


  /// Section Widget
  Widget _buildDeliveryNoteList(BuildContext context) {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) {
        return SizedBox(height: 18.v);
      },
      itemCount: trackVM.trackmydelivery.value.data!.length,
      itemBuilder: (context, index) {
        final item = trackVM.trackmydelivery.value.data![index];
        return InkWell(
          onTap: (){

            Navigator.pushNamed(
                context, RouteName.trackMyDeliveryMapScreen);
          },
          child: DeliverynotelistItemWidget(
            dn_no: item.dn_no!,
            truck_no: item.truck_no!,
            dn_date: item.dn_date!,
            project_name: item.project_name!,
            product_code: item.product_code!,
            product_description: item.product_description!,
            station_name: item.station_name!,
            deliver_qty: item.deliver_qty!.toString(),
            truck_name: item.truck_name!,
            truck_driver: item.truck_driver!,
            driver_code: item.driver_code!,
            plate_number: item.plate_number.toString(),
            car_track_id: item.car_track_id.toString(),
          ),
        );
      },
    );
  }
}

