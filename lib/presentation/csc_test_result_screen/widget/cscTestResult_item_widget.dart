import 'package:flutter/material.dart';
import 'package:oxive/controller/cscTestResult/csctestresult_view_model.dart';
import 'package:oxive/presentation/csc_test_result_screen/widget/PDFdownloadpage.dart';
import '../../../core/app_export.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CsctestresultItemWidget extends StatefulWidget {
  final String dn_no, project_name, dn_date, cus_name, product_description, product_code, pending_testCount,file_path;

   CsctestresultItemWidget({
    Key? key,
    required this.dn_no,
    required this.project_name,
    required this.dn_date,
    required this.cus_name,
    required this.product_description,
    required this.product_code,
     required this.pending_testCount,
     required this.file_path
  }) : super(key: key);

  @override
  State<CsctestresultItemWidget> createState() => _CsctestresultItemWidgetState();
}

class _CsctestresultItemWidgetState extends State<CsctestresultItemWidget> {
  final csctestVM = Get.put(CsctestresultViewModel());

  @override
  void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      margin: EdgeInsets.only(bottom: 16.v),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.h),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "DN No: " + widget.dn_no,
                style: theme.textTheme.bodyMedium!.copyWith(
                  height: 1.29,
                ),
              ),
              IconButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Pdfdownloadpage(title: 'PDF Download')),
                    );
                  },
                  icon: Icon(Icons.download_rounded,color: Colors.grey,size: 24.h))
            ],
          ),
          Text(
            "Customer Name: " + widget.cus_name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.h,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8.v),
          Text(
            "Dn Date                      :  " + widget.dn_date,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Project Name            :  " + widget.project_name,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Product Name          :  " + widget.product_description,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Product Code           :  " + widget.product_code,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
          SizedBox(height: 5.v),
          Text(
            "Pending Test Count :  " + widget.pending_testCount,
            style: theme.textTheme.bodyMedium!.copyWith(
              height: 1.29,
            ),
          ),
        ],
      ),
    );
  }
}
