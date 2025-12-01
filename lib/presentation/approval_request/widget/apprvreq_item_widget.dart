import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:oxive/controller/approval_request/apprvreq_view_model.dart';
import 'package:oxive/presentation/approval_request/widget/apprvreq_detail_screen.dart';

class ApprvreqItemWidget extends StatefulWidget {
  final String item_id, item_name;

  ApprvreqItemWidget({
    Key? key,
    required this.item_id,
    required this.item_name,
  }) : super(key: key);

  @override
  State<ApprvreqItemWidget> createState() => _ApprvreqItemWidgetState();
}

class _ApprvreqItemWidgetState extends State<ApprvreqItemWidget> {
  final apprvVM = Get.put(ApprvreqViewModel());

  @override
  void initState() {
    super.initState();
    apprvVM.getapprovereqvalue(widget.item_id,context,false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
          title: Text(
            widget.item_name,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
          ),
          onTap: () async {
            await apprvVM.getapprovereqvalue(widget.item_id,context,false);

            Get.to(() => ApprvreqDetailScreen(approvedata: apprvVM.approvereqvalue.value));
          },
        ),
        Divider(
          color: Colors.grey,
          thickness: 0.5,
          height: 0,
        ),
      ],
    );
  }
}
