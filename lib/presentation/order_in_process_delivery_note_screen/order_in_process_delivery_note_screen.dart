import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oxive/controller/orderinprocess/orderinprocess_view_model.dart';
import 'package:oxive/models/my_odrPros_model/odrIPFdeliverynote_model.dart';

class OrderInProcessDeliveryNoteScreen extends StatefulWidget {
  String order_id;
  OrderInProcessDeliveryNoteScreen({
    Key? key,
    required this.order_id
  }) : super(key: key);

  @override
  _OrderInProcessDeliveryNoteScreenState createState() => _OrderInProcessDeliveryNoteScreenState();
}

class _OrderInProcessDeliveryNoteScreenState extends State<OrderInProcessDeliveryNoteScreen> {
  final deliveryVM = Get.put(OrderinprocessViewModel());

  @override
  void initState() {
    super.initState();
    deliveryVM.getdeliverynote(widget.order_id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Order In Process Delivery Note', style: TextStyle(color: Colors.black)),
      ),
      body: Obx(() {
        if (deliveryVM.deliverynote.value.data == null) {
          return Center(child: CircularProgressIndicator());
        }

        List<Data> deliveryData = deliveryVM.deliverynote.value.data!;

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
          SizedBox(height: 8), // Top spacing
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
                  item.approve_qty != null ? item.approve_qty!.toStringAsFixed(2) : '',
                  width: 0.15,
                  alignment: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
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