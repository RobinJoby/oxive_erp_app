import 'package:flutter/material.dart';
import 'package:oxive/controller/leave_request/leave_req_view_model.dart';
import 'package:oxive/controller/passport_request/passport_req_view_model.dart';
import 'package:oxive/presentation/my_leave_request_page/widget/leavereq_item_widget.dart';
import 'package:oxive/presentation/my_passport_req_page/widget/passportreq_item_widget.dart';
import '../../core/app_export.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable
import 'package:circular_gradient_spinner/circular_gradient_spinner.dart';
import 'package:get/get.dart';

class MyPassportReqPage extends StatefulWidget {
  String type;

  MyPassportReqPage({Key? key,required this.type})
      : super(
    key: key,
  );

  @override
  MyPassportReqPageState createState() => MyPassportReqPageState();
}

class MyPassportReqPageState extends State<MyPassportReqPage>
    with AutomaticKeepAliveClientMixin<MyPassportReqPage> {
  final viewlistVM = Get.put(PassportReqViewModel()) ;

  void initState() {
    // TODO: implement initState
    super.initState();
    viewlistVM.getpassportrequest(widget.type);

  }
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  decoration: BoxDecoration(image: new DecorationImage(
                    image: ExactAssetImage('assets/images/background.png'),
                    fit: BoxFit.fitHeight,
                  ),),
                  height: MediaQuery
                      .of(context)
                      .size
                      .height,
                  width: double.maxFinite,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [

                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 24.h,
                            right: 20.h,
                          ),
                          child: Row(
                            children: [_buildOrderDetails(context)],
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  /// Section Widget
  Widget _buildOrderDetails(BuildContext context) {
    return Expanded(
      child: viewlistVM.passportrequest.value.data != null ? ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 18.v,
          );
        },
        itemCount: viewlistVM.passportrequest.value.data!.length,
        itemBuilder: (context, index) {
          return PassportreqItemWidget(
            doc_no:viewlistVM.passportrequest.value.data![index].doc_no!,
            days: viewlistVM.passportrequest.value.data![index].days!.toString(),
            status: viewlistVM.passportrequest.value.data![index].status!,
            request_type: viewlistVM.passportrequest.value.data![index].req_type!,
            start_date: viewlistVM.passportrequest.value.data![index].reqfrom_date!,
            end_date: viewlistVM.passportrequest.value.data![index].reqto_date!,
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
