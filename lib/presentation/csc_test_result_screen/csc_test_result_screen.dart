import 'package:flutter/material.dart';
import 'package:oxive/controller/cscTestResult/csctestresult_view_model.dart';
import 'package:oxive/controller/deliverynoteaccept/deliveryaccept_view_model.dart';
import 'package:oxive/presentation/csc_test_result_screen/widget/cscTestResult_item_widget.dart';
import 'package:oxive/presentation/delivery_note_screen/widget/delivery_note_item_widget.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class CscTestResultScreen extends StatefulWidget {
  const CscTestResultScreen({Key? key}) : super(key: key);

  @override
  CscTestResultScreenState createState() => CscTestResultScreenState();
}

class CscTestResultScreenState extends State<CscTestResultScreen>
    with AutomaticKeepAliveClientMixin<CscTestResultScreen> {

  final cscTestVM = Get.put(CsctestresultViewModel());

  @override
  void initState() {
    super.initState();
    cscTestVM.getcscTestResult();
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
          title: Text('CSC Test Result', style: TextStyle(color: Colors.black)),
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
      child: cscTestVM.cscTestResult.value.data != null
          ? ListView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 16.v),
        itemCount: cscTestVM.cscTestResult.value.data!.length,
        itemBuilder: (context, index) {
          var note = cscTestVM.cscTestResult.value.data![index];
          return CsctestresultItemWidget(
            dn_no: note.dn_no!,
            project_name: note.project_name!,
            dn_date: note.dn_date!,
            cus_name: note.cus_name!,
            product_description: note.product_description!,
            product_code: note.product_code!,
            pending_testCount: note.pending_testCount!,
              file_path: note.project_name!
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
