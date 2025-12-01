import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../controller/login/login_view_model.dart';
import '../../../core/app_export.dart';
import '../../../res/routes/routes_name.dart'; // ignore: must_be_immutable

class NewordergridItemWidget extends StatefulWidget {
  int index;
  NewordergridItemWidget({Key? key,required this.index})
      : super(
    key: key,
  );
  @override
  State<NewordergridItemWidget> createState() =>
      _NewordergridItemState();
}

class _NewordergridItemState extends State<NewordergridItemWidget> {

  List names = ['New \nOrder','View \nOrder Request','Order \nin Process','My \nDelivery Note','Track My \nDelivery GPS','My Leave \nRequest','Leave Request \nApproval','Passport \nRequest Approval','My Passport \nRequest','Approval Request','Safety Document','Asset Scan'];

  List images = ['Appvdnsicon.png','viewordericon.png','orderprocicon.png','viewmydnsicon.png','orderprocicon.png','viewleaverequesticon.png','leverequesticon.png','pasportrequesticon.png','viewpasportrequesticon.png','viewpasportrequestappicon.png','viewsafteydocscanicon.png','viewassetdocscanicon.png'];

 // List routes = ['newOrderScreen','','orderInProcessScreen','orderInProcessDeliveryNoteScreen','trackMyDeliveryScreen'];



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        if(widget.index == 0){
          Navigator.pushNamed(context, RouteName.newOrderScreen);

        }else if(widget.index == 1){
          Navigator.pushNamed(context, RouteName.myOrdersAllTabContainerScreen);
        }
        else if(widget.index == 2){
          Navigator.pushNamed(context, RouteName.orderInProcessScreen);
        }
        else if(widget.index == 3){
          Navigator.pushNamed(context, RouteName.myDeliveryScreen);
        }
        else if(widget.index == 4){
          Navigator.pushNamed(context, RouteName.trackMyDeliveryScreen);
        }
        else if(widget.index == 5){
          Navigator.pushNamed(context, RouteName.myLeaveRequestTabContainerScreen);
        }
        else if(widget.index == 6){
         // Navigator.pushNamed(context, RouteName.myLeaveRequestApprovalScreen);
        }
      },
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.only(
          left: 8.h,
          top: 12.v,
          bottom: 12.v,
        ),
        decoration: AppDecoration.outlineGray.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
            color: widget.index == 0 ?  appTheme.lightBlue50 :  Colors.white
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 6.h),
              child: Text(
                names[widget.index],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge!.copyWith(
                  height: 1.13,
                ),
              ),
            ),
            SizedBox(height: 16.v),
            Padding(
                padding: EdgeInsets.only(right: 10.h),
                child: CustomImageView(
                  imagePath: 'assets/images/'+images[widget.index],
                  height: 50.v,
                  width: 58.h,
                  alignment: Alignment.centerRight,
                ))
          ],
        ),
      )
    );

  }
}
