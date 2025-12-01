import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner_sit/flutter_barcode_scanner.dart';
import 'package:get/get.dart';
import 'package:oxive/controller/barcode_scanner/barcode_scanner_view_model.dart';

class SafetyDocumentPage extends StatefulWidget {
  @override
  _SafetyDocumentPageState createState() => _SafetyDocumentPageState();
}

class _SafetyDocumentPageState extends State<SafetyDocumentPage> {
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
        brcodeVM.getbarcodedata(barcode);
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

        if (brcodeVM.barcodedata.value.data == null) {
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
                    child: Text('Barcode :',style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                  SizedBox(
                    width: 130.0,
                    child: Text(brcodeVM.barcodedata.value.data![0].barcode!,style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),

                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130.0,
                    child: Text('Item Desc :',style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 180,
                    child: Text(brcodeVM.barcodedata.value.data![0].item_desc!,style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Branch Name :',
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 200,
                    child: Text(brcodeVM.barcodedata.value.data![0].branch_name!,
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child:  Text('Station Name :',
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),

                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.barcodedata.value.data![0].station_name!,
                      style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Vendor Name :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.barcodedata.value.data![0].vendor_name!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child:  Text('Brand Name :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child:  Text(brcodeVM.barcodedata.value.data![0].brand_name!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Asset Desc :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child:  Text(brcodeVM.barcodedata.value.data![0].asset_desc!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Issue Date :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.barcodedata.value.data![0].issue_date!,
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text('Expiry Date :',
                      style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.w400),),
                  ),


                  SizedBox(
                    width: 130,
                    child: Text(brcodeVM.barcodedata.value.data![0].expiry_date!,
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
