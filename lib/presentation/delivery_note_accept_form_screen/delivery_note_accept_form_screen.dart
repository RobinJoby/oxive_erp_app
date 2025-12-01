import 'package:flutter/material.dart';
import 'package:oxive/controller/deliverynoteaccept/deliveryaccept_view_model.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

class DeliveryNoteAcceptFormScreen extends StatefulWidget {


  String dn_number,project,finyearId;
  DeliveryNoteAcceptFormScreen({
    Key? key,
    required this.dn_number,
    required this.project,
    required this.finyearId
  })
      : super(
          key: key,
        );

  @override
  State<DeliveryNoteAcceptFormScreen> createState() => _DeliveryNoteAcceptFormScreenState();
}

class _DeliveryNoteAcceptFormScreenState extends State<DeliveryNoteAcceptFormScreen> {
  final dvyAccptVM = Get.put(DeliveryacceptViewModel()) ;

  SignatureController _signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  void initState() {
    // TODO: implement initState
    super.initState();

  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.whiteA700,
        resizeToAvoidBottomInset: false,
        body: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 156.h,
                padding: EdgeInsets.symmetric(vertical: 10.v),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      ImageConstant.imgEllipse94,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [_buildAppBar(context), SizedBox(height: 10.v)],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    margin: EdgeInsets.only(left: 20.h),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [

                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            width: double.maxFinite,
                            margin: EdgeInsets.only(right: 20.h),
                            padding: EdgeInsets.symmetric(horizontal: 6.h),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.project,
                                  style: theme.textTheme.titleMedium,
                                ),
                                SizedBox(height: 24.v),
                                Container(
                                  width: double.maxFinite,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 28.h,
                                    vertical: 22.v,
                                  ),
                                  decoration: AppDecoration.outlineGray.copyWith(
                                    borderRadius:
                                    BorderRadiusStyle.roundedBorder10,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(height: 8.v),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          "Rejected Qty",
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ),
                                      _buildQuantityInput(context),
                                      SizedBox(height: 14.v),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          "Remarks",
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ),
                                      _buildRemarksInput(context),
                                      // SizedBox(height: 16.v),
                                      // Align(
                                      //   alignment: Alignment.centerLeft,
                                      //   child: Text(
                                      //     "Signature",
                                      //     style: theme.textTheme.bodyMedium,
                                      //   ),
                                      // ),
                                      // _buildRemarksSection(context),
                                      SizedBox(height: 38.v),
                                      _buildAcceptButton(context)
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),

      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      // title: Text('Profile'),
      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  /// Section Widget
  Widget _buildQuantityInput(BuildContext context) {
    return CustomTextFormField(
      textInputType: TextInputType.number,
      controller: dvyAccptVM.quantityInputController.value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please fill the field';
        }
        return null;
      },
      hintText: "Eg. Qty",
      hintStyle: CustomTextStyles.bodyMediumGray500_1,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.h,
        vertical: 12.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildRemarksInput(BuildContext context) {
    return CustomTextFormField(
      controller: dvyAccptVM.remarksInputController.value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please fill the field';
        }
        return null;
      },
      hintText: "Enter here",
      hintStyle: CustomTextStyles.bodyMediumGray500_1,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.h,
        vertical: 12.v,
      ),
    );
  }


  /// Section Widget
  Widget _buildAcceptButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.of(context).pop();
            dvyAccptVM.dvyacceptformApi(context, widget.dn_number,widget.finyearId);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.h),
          ),
        ),
        child: Text(
          "Accept",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.h,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
