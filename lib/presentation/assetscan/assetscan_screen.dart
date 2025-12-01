import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner_sit/flutter_barcode_scanner.dart';
import 'package:get/get.dart';
import 'package:oxive/controller/barcode_scanner/barcode_scanner_view_model.dart';

class AssetscanScreen extends StatefulWidget {
  @override
  _AssetscanScreenState createState() => _AssetscanScreenState();
}

class _AssetscanScreenState extends State<AssetscanScreen> {
  String _scannedBarcode = "";
  final brcodeVM = Get.put(BarcodeScannerViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();

  }

  Future<void> scanBarcode() async {
    try {
      String barcode = await FlutterBarcodeScanner.scanBarcode(
        "#ff6666",
        "Cancel",
        true,
        ScanMode.BARCODE,
      );

      print(barcode);

      setState(() {
        _scannedBarcode = barcode;
      });

      if (barcode != '-1') {
        brcodeVM.getassetdata(barcode);
      }
    } catch (e) {
      setState(() {
        _scannedBarcode = 'Failed to get barcode';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scan'),
        backgroundColor: Colors.blue,
      ),
      body: _scannedBarcode != "" ? Obx(() {

        if (brcodeVM.assetdata.value.data == null) {
          return Center(child: Text('No Data Found'));
        }

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 130.0,
                    child: Text('Asset Code :',style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                  SizedBox(
                    width: 130.0,
                    child: Text(brcodeVM.assetdata.value.data![0].assetcode!,style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),

                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130.0,
                    child: Text('Asset Name :',style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.assetdata.value.data![0].asset_name!,style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Ref No :',
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.assetdata.value.data![0].ref_no!,
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child:  Text('Division Code :',
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.assetdata.value.data![0].dvn_code!,
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Division Name :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.assetdata.value.data![0].dvn_name!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child:  Text('Station Code :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child:  Text(brcodeVM.assetdata.value.data![0].station_code!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Station Name :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child:  Text(brcodeVM.assetdata.value.data![0].station_name!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
            ],
          ),
        );

      }) : Center(
        child: Text("Scan Barcode"),
      ) ,
      floatingActionButton: FloatingActionButton(
        onPressed: scanBarcode,
        child: Icon(Icons.qr_code_scanner),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
