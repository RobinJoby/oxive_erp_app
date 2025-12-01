import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oxive/controller/my_delivery/mydelivery_view_model.dart';
import 'package:oxive/models/my_delivery_note/delivery_note_model.dart';
import 'package:oxive/presentation/my_delivery_screen/widgets/filter_screen.dart';

class MyDeliveryScreen extends StatefulWidget {
  @override
  _MyDeliveryScreenState createState() => _MyDeliveryScreenState();
}

class _MyDeliveryScreenState extends State<MyDeliveryScreen> {
  final deliveryVM = Get.put(MydeliveryViewModel());

  @override
  void initState() {
    super.initState();
    deliveryVM.getmydelivery();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('My Delivery', style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FilterScreen()),
              );
            },
            icon: Icon(Icons.filter_list),
          ),
        ],
      ),
      body: Obx(() {
        if (deliveryVM.mydelivery.value.data == null) {
          return Center(child: CircularProgressIndicator());
        }

        List<Data> deliveryData = deliveryVM.mydelivery.value.data!;

        return Column(
          children: [
            _buildHeaderRow(),
            Expanded(
              child: ListView.builder(
                itemCount: deliveryData.length,
                itemBuilder: (context, index) {
                  return _buildDataRow(deliveryData[index]);
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeaderRow() {
    return Container(
      color: Colors.grey[200],
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          _buildHeaderCell('DN NO', width: 0.22),
          _buildHeaderCell('Date', width: 0.18),
          _buildHeaderCell('Code', width: 0.18),
          _buildHeaderCell('Description', width: 0.27),
          _buildHeaderCell('Qty', width: 0.15, alignment: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text, {required double width, TextAlign alignment = TextAlign.left}) {
    return Container(
      width: MediaQuery.of(context).size.width * width,
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        textAlign: alignment,
      ),
    );
  }

  Widget _buildDataRow(Data item) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Column(
        children: [
          SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDataCell(
                  item.dn_no ?? '',
                  width: 0.22,
                ),
                _buildDataCell(
                  (item.dn_date ?? ''),
                  width: 0.18,
                ),
                _buildDataCell(
                  item.product_code ?? '',
                  width: 0.18,
                ),
                _buildWrappedDescriptionCell(
                  item.product_description ?? '',
                  width: 0.27,
                ),
                _buildDataCell(
                  item.order_qty != null ? item.order_qty!.toStringAsFixed(2) : '',
                  width: 0.15,
                  alignment: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: 8), // Bottom spacing
        ],
      ),
    );
  }

  Widget _buildDataCell(String text, {
    required double width,
    TextAlign alignment = TextAlign.left,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width * width,
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Center(
        child: Text(
          text,
          style: TextStyle(fontSize: 13),
          textAlign: alignment,
        ),
      ),
    );
  }

  Widget _buildWrappedDescriptionCell(String text, {required double width}) {
    return Container(
      width: MediaQuery.of(context).size.width * width,
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        text,
        style: TextStyle(fontSize: 13),
        softWrap: true,
        maxLines: 4, // Allow up to 4 lines of text
      ),
    );
  }

}