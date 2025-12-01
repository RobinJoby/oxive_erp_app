import 'package:flutter/material.dart';
import 'package:oxive/controller/approval_request/apprvreq_view_model.dart';
import 'package:oxive/controller/cscTestResult/csctestresult_view_model.dart';
import 'package:oxive/controller/deliverynoteaccept/deliveryaccept_view_model.dart';
import 'package:oxive/presentation/approval_request/widget/apprvreq_item_widget.dart';
import 'package:oxive/presentation/csc_test_result_screen/widget/cscTestResult_item_widget.dart';
import 'package:oxive/presentation/delivery_note_screen/widget/delivery_note_item_widget.dart';
import '../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class ApprovalReqScreen extends StatefulWidget {
  const ApprovalReqScreen({Key? key}) : super(key: key);

  @override
  ApprovalReqScreenState createState() => ApprovalReqScreenState();
}

class ApprovalReqScreenState extends State<ApprovalReqScreen>
    with AutomaticKeepAliveClientMixin<ApprovalReqScreen> {

  final appvrVM = Get.put(ApprvreqViewModel());

  @override
  void initState() {
    super.initState();
    appvrVM.getapprovereq();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff1c4584),
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text('Approval Types', style: TextStyle(color: Colors.black)),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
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
      child: appvrVM.approvereq.value.data != null
          ? ListView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 16.0),
        itemCount: appvrVM.approvereq.value.data!.length,
        itemBuilder: (context, index) {
          var note = appvrVM.approvereq.value.data![index];
          return ApprvreqItemWidget(
            item_id: note.id!,
            item_name: note.description!,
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
