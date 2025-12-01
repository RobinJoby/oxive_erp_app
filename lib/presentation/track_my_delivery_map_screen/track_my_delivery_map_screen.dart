import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../controller/trackmydelivery/trackmydelivery_view_model.dart';
import '../../core/app_export.dart';
import '../../utils/utils.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'package:get/get.dart';

class TrackMyDeliveryMapScreen extends StatefulWidget {
  const TrackMyDeliveryMapScreen({Key? key})
      : super(
    key: key,
  );

  @override
  TrackMyDeliveryMapScreenState createState() => TrackMyDeliveryMapScreenState();
}

class TrackMyDeliveryMapScreenState extends State<TrackMyDeliveryMapScreen> {

  final trackmapVM = Get.put(TrackmydeliveryViewModel()) ;
  BitmapDescriptor? customIcon1 ;


  void initState() {
    // TODO: implement initState
    super.initState();
    trackmapVM.gettrackmydeliverymap();
    _setCustomMarkerIcon();
  }



  // Load a custom image as a marker icon
  void _setCustomMarkerIcon() async {
    customIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(64, 64)),
      'assets/images/lorry2.png', // Path to your custom marker icon
    );
  }


  double CAMERA_ZOOM = 16;
  double CAMERA_TILT = 80;
  double CAMERA_BEARING = 30;

  Completer<GoogleMapController> _controller = Completer();
  Set<Marker> _markers = Set<Marker>();
// for my drawn routes on the map
  Set<Polyline> _polylines = Set<Polyline>();
  List<LatLng> polylineCoordinates = [];

  late BitmapDescriptor customIcon;  // Variable for the custom icon


  Future<void> showPinsOnMap() async {

    // add the initial source location pin
    _markers.add(Marker(
        markerId: MarkerId('Current location'),
        position: LatLng(10.055772,76.324715),
        onTap: () {

        },
        icon:customIcon));


    // add the initial source location pin
    _markers.add(Marker(
        markerId: MarkerId('Office location'),
        position: LatLng(10.0684145,76.3285495),
        onTap: () {

        },
        icon:customIcon));


  }
  late GoogleMapController mapController;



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
        body: _buildContent()
      );
    });
  }

  Widget _buildContent() {

    if (trackmapVM.loadingmap.value) {
      return Center(
        child: CircularProgressIndicator(),
      );
    } else if (trackmapVM.trackmydeliverymap.value.data == null || trackmapVM.trackmydeliverymap.value.data!.isEmpty) {
      return Center(
        child: Text("NO DATA FOUND"),
      );
    } else {
      CameraPosition initialCameraPosition = CameraPosition(
          zoom: CAMERA_ZOOM,
          tilt: CAMERA_TILT,
          bearing: CAMERA_BEARING,
          target:  LatLng(double.parse(trackmapVM.trackmydeliverymap.value.data![0].out_latitude.toString()),double.parse(trackmapVM.trackmydeliverymap.value.data![0].out_longitude.toString())));

      return  GoogleMap(
          myLocationEnabled: true,
          compassEnabled: true,
          tiltGesturesEnabled: false,
          markers: _markers,
          polylines: _polylines,zoomGesturesEnabled: true,
          mapType: MapType.normal,
          initialCameraPosition: initialCameraPosition,
          onTap: (LatLng loc) {
            // pinPillPosition = -100;
          },
          onMapCreated: (GoogleMapController controller)  {
            mapController = controller;
            _controller.complete(controller);
            // my map has completed being created;
            // i'm ready to show the pins on the map

            for(int index=0; index < trackmapVM.trackmydeliverymap.value.data!.length;index++){
              setState(() {

              _markers.add(Marker(
                  markerId: MarkerId(trackmapVM.trackmydeliverymap.value.data![index].out_vehicle_id.toString()),
                /*  infoWindow: InfoWindow(
                    title: 'Project Name : '+trackmapVM.trackmydeliverymap.value.data![index].ProjectName.toString()+'\nCustomer Name : '+trackmapVM.trackmydeliverymap.value.data![index].CustomerName.toString()+'\nVehicle ID : '+trackmapVM.trackmydeliverymap.value.data![index].out_vehicle_id.toString()+'\nLoad Quantity : '+trackmapVM.trackmydeliverymap.value.data![index].ThisLoadQuantity.toString(),
                    snippet: 'Updated Date : '+trackmapVM.trackmydeliverymap.value.data![index].DateUpdate.toString()+'\nDriver Name : '+trackmapVM.trackmydeliverymap.value.data![index].out_driver.toString(),
                  ),*/
                  position: LatLng(double.parse(trackmapVM.trackmydeliverymap.value.data![index].out_latitude.toString()),double.parse(trackmapVM.trackmydeliverymap.value.data![index].out_longitude.toString())),
                  onTap: () {

                     showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.red),
                            SizedBox(width: 10),
                            Flexible(child: Text(trackmapVM.trackmydeliverymap.value.data![index].ProjectName.toString(),style: TextStyle(fontSize: 15,),maxLines: 2,overflow: TextOverflow.ellipsis,),),

                          ],
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Customer Name : '+trackmapVM.trackmydeliverymap.value.data![index].CustomerName.toString()),
                            SizedBox(height: 10),
                            Text('Vehicle ID : '+trackmapVM.trackmydeliverymap.value.data![index].out_vehicle_id.toString()),
                            SizedBox(height: 10),
                            Text('Load Quantity : '+trackmapVM.trackmydeliverymap.value.data![index].ThisLoadQuantity.toString()),
                            SizedBox(height: 10),
                            Text('Location : '+trackmapVM.trackmydeliverymap.value.data![index].Landmark.toString()),
                            SizedBox(height: 10),
                            Text('Updated Date  : '+trackmapVM.trackmydeliverymap.value.data![index].DateUpdate.toString()),
                            SizedBox(height: 10),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("Close"),
                          ),
                        ],
                      ),
                    );

                //    mapController.showMarkerInfoWindow(MarkerId(trackmapVM.trackmydeliverymap.value.data![index].out_vehicle_id.toString()));

                  },
                  icon:customIcon));

            });

            }



          });
    }
  }


}
