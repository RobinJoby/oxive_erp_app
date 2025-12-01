import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_req_approve/levreqappr_view_model.dart';
import 'package:oxive/controller/passport_req_approve/passreqappr_view_model.dart';
import 'package:oxive/presentation/leave_req_apprv/widget/levreqappr_item_widget.dart';
import 'package:oxive/presentation/passport_req_apprv/widget/passreqappr_item_widget.dart';
import '../../core/app_export.dart';
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import '../../widgets/app_bar/appbar_leading_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'package:get/get.dart';

class PassportReqApprpage extends StatefulWidget {
  const PassportReqApprpage({Key? key})
      : super(
    key: key,
  );

  @override
  PassportReqApprpageState createState() => PassportReqApprpageState();
}

class PassportReqApprpageState extends State<PassportReqApprpage>
    with AutomaticKeepAliveClientMixin<PassportReqApprpage> {

  final levreqapprVM = Get.put(PassreqapprViewModel());

  void initState() {
    // TODO: implement initState
    super.initState();
    levreqapprVM.getpassreqappr(context,false);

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
          title: Text('Passport Request Approval', style: TextStyle(color: Colors.black)),
          // actions: [
          //   IconButton(
          //     onPressed: () {
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => FilterOrderProcess()),
          //       );
          //     },
          //     icon: Icon(Icons.filter_list),
          //   ),
          // ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              //     width: double.maxFinite,
              child: Stack(
                alignment: Alignment.center,
                children: [

                  Container(
                    decoration: BoxDecoration(image: new DecorationImage(
                      image: ExactAssetImage('assets/images/background.png'),
                      fit: BoxFit.fitHeight,
                    ),),
                    padding: EdgeInsets.only(
                      left: 24.h,
                      right: 20.h,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            padding: EdgeInsets.symmetric(horizontal: 4.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildDeliveryNoteList(context)
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      );
    });
  }

  /// Section Widget
  Widget _buildDeliveryNoteList(BuildContext context) {
    //  print('length');
    // print(levreqapprVM.levreqappr.value.data!.length);
    return Expanded(
      child: levreqapprVM.passreqappr.value.data != null ? ListView.separated(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 15.v,
          );
        },
        itemCount: levreqapprVM.passreqappr.value.data!.length,
        itemBuilder: (context, index) {
          return PassreqapprItemWidget(
            status:levreqapprVM.passreqappr.value.data![index].status!,
            request_type: levreqapprVM.passreqappr.value.data![index].req_type!,
            start_date: levreqapprVM.passreqappr.value.data![index].start_date!,
            end_date: levreqapprVM.passreqappr.value.data![index].end_date!,
            days: levreqapprVM.passreqappr.value.data![index].days!.toString(),
            doc_no: levreqapprVM.passreqappr.value.data![index].doc_no!,
          );
        },
      ):
      Center(
        child: CircularGradientSpinner(
          color: Colors.blue,
          size: 50,
          strokeWidth: 5,
        ),
      ),
    );
  }
}
