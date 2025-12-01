import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:oxive/controller/approval_request/apprvreq_view_model.dart';
import 'package:oxive/models/approval_request/appvreqvalues_model.dart';
import 'package:oxive/widgets/custom_text_form_field.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';

const List<String> _culist = ['ACCEPT', 'REJECT'];

class ApprvreqDetailScreen extends StatefulWidget {
  final AppvreqvaluesModel approvedata;

  ApprvreqDetailScreen({Key? key, required this.approvedata}) : super(key: key);

  @override
  State<ApprvreqDetailScreen> createState() => _ApprvreqDetailScreenState();
}

class _ApprvreqDetailScreenState extends State<ApprvreqDetailScreen> {
  final approveVM = Get.put(ApprvreqViewModel());
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Approval Details'),
      ),
      body: Obx(() => Padding(
        padding: const EdgeInsets.all(16.0),
        child: approveVM.approvereqvalue.value.data == null || approveVM.approvereqvalue.value.data!.isEmpty
            ? Center(
          child: Text(
            'No data found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
          ),
        )
            : ListView.builder(
          itemCount: approveVM.approvereqvalue.value.data!.length,
          itemBuilder: (context, index) {
            final item = approveVM.approvereqvalue.value.data![index];
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.label1 != null && item.value1 != null)
                      Text('${item.label1} : ${item.value1}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label2 != null && item.value2 != null)
                      Text('${item.label2} : ${item.value2}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label3 != null && item.value3 != null)
                      Text('${item.label3} : ${item.value3}', style: TextStyle(fontWeight: FontWeight.w400)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (item.label4 != null && item.value4 != null)
                          Text('${item.label4} : ${item.value4}', style: TextStyle(fontWeight: FontWeight.w400)),
                        if (item.approval_req == 'Y')
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: Icon(Icons.reply),
                              color: Colors.blue,
                              onPressed: () {
                                _showUpdateDialog(context, item);
                              },
                            ),
                          ),
                      ],
                    ),
                    if (item.label5 != null && item.value5 != null)
                      Text('${item.label5} : ${item.value5}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label6 != null && item.value6 != null)
                      Text('${item.label6} : ${item.value6}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label7 != null && item.value7 != null)
                      Text('${item.label7} : ${item.value7}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label8 != null && item.value8 != null)
                      Text('${item.label8} : ${item.value8}', style: TextStyle(fontWeight: FontWeight.w400)),
                    SizedBox(height: 8.0),
                    if (item.label9 != null && item.value9 != null)
                      Text('${item.label9} : ${item.value9}', style: TextStyle(fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
            );
          },
        ),
      )),
    );
  }

  void _showUpdateDialog(BuildContext context, Data item) {
    AlertDialog alert = AlertDialog(
      title: Text("Update Status: ", style: TextStyle(fontSize: 18)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomDropdown<String>(
            hintText: 'Select value',
            items: _culist,
            initialItem: selectedValue,
            excludeSelected: false,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
            },
          ),
          SizedBox(height: 10.0),
          Text(
            'Enter Remark',
            style: theme.textTheme.bodyMedium,
          ),
          CustomTextFormField(
            controller: approveVM.RemarkController.value,
            hintText: 'Eg remark',
            hintStyle: CustomTextStyles.bodyMediumGray500,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter value';
              }
              return null;
            },
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          child: Text("Cancel", style: TextStyle(color: Colors.white)),
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),
        ElevatedButton(
          child: Text("Confirm", style: TextStyle(color: Colors.white)),
          onPressed: () {
            Navigator.of(context).pop();
            approveVM.approveApi(
                item.value1 ?? '',
                item.finyearid.toString(),
                item.item_id ?? '',
                item.id ?? '',
                item.approval_req ?? '',
                context
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff1c4584),
          ),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}