import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/payment/installment/api/api_services.dart';
import 'package:gold_scheme_project/screens/payment/installment/data/GetInstallmentPay.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/card_text_field.dart';
import 'package:gold_scheme_project/widgets/custom_dropdown.dart';
import 'package:gold_scheme_project/widgets/heading_text.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class InstallmentPayment extends StatefulWidget {
  final TextEditingController customerCodeController;
  final String schemeId;
  final String schemeName;
  final TextEditingController txt1;
  const InstallmentPayment({super.key,
    required this.customerCodeController,
    required this.schemeId,
    required this.schemeName,
    required this.txt1,
  });

  @override
  State<InstallmentPayment> createState() => _InstallmentPaymentState();
}

class _InstallmentPaymentState extends State<InstallmentPayment> {
  final TextEditingController referenceNumber = TextEditingController();
  final TextEditingController paidAmount = TextEditingController();

  String selectedDateText = '';
  String selectedSchemeText = '';
  String? currentDate,customerName,startDate,code;
  int? mobileNo,schemeAmount,installmentDuration,totalPayedMonth,customerId,pincode,balanceAmount;
  int time=0;
  static const List<String> list = <String>['Morning', 'Evening'];
  String dropdownValue = list.first;
  InstallmentPaymentApiMethod installmentPaymentApiMethod=InstallmentPaymentApiMethod();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future getInstallmentPayDetails() async {
    String companyId= ShopNamePage.id. toString();
    String customerCode = widget.customerCodeController.text.toString();
    String schemeId= widget.schemeId;
    try {
      String url = '$baseUrl/installmentcustomer?company_id=$companyId&customer_code=$customerCode&scheme_type=1&scheme_id=$schemeId';
      http.Response response = await http.post(Uri.parse(url));
      if (response.statusCode == 200) {
        debugPrint('customer code api Success');
        debugPrint('Response body: ${response.body}');
        dynamic responseData = json.decode(response.body);
        GetInstallmentPay getInstallmentPay = GetInstallmentPay.fromJson(responseData);
        setState(() {
          customerId=getInstallmentPay.customer?.id;
          code=getInstallmentPay.customer?.customerCode;
          customerName=getInstallmentPay.customer?.customerName;
          mobileNo =getInstallmentPay.customer?.phone;
          schemeAmount=getInstallmentPay.customer?.schemeAmount;
          startDate=getInstallmentPay.customer?.schemeDate;
          installmentDuration=getInstallmentPay.totalSchemeDuration;
          totalPayedMonth =getInstallmentPay.totalPaymonth;
          pincode= getInstallmentPay.customer?.pincode;
          balanceAmount=getInstallmentPay.balanceAmount;
        });
      }
      else {
        debugPrint('Failed with status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void initState() {
    currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    getInstallmentPayDetails();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar:  AppBarDesign(onTap: (){Navigator.pop(context);}),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10.0, top: 20.0),
                child: Text(
                  'Installment Payment :',
                  style: TextStyle(
                    fontSize: 19,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 40, right: 220),
                child: Divider(
                  thickness: 2,
                  color: Color(0XFFFF9300),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child:
                Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeadingText('Customer Id'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText:code,
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Customer Name'),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: customerName,
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Mobile Number'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: mobileNo.toString(),
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Scheme Name'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: widget.schemeName,
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Scheme Amount'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: schemeAmount.toString(),
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Scheme Start date'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: startDate,
                            readonly: false,
                          ),
                        ),
                      ),

                      const HeadingText('Installemet Duration'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText:installmentDuration.toString(),
                            readonly: false,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const HeadingText('Total Payed Month'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: totalPayedMonth.toString(),
                            readonly: false,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const HeadingText('Balance Amount'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: balanceAmount.toString(),
                            readonly: false,
                          ),
                        ),
                      ),
                      const HeadingText('Paid/Received amount'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: paidAmount,
                            keyboardType: TextInputType.number,
                            validatorText:'Enter Your Paid Amount' ,
                          ),
                        ),
                      ),
                      const HeadingText('Reference Number'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: referenceNumber,
                            keyboardType: TextInputType.number,
                            validatorText: 'Enter Your Reference Number',
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const HeadingText('Payment Mode'),
                      const SizedBox(
                        height: 10,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: 'Online',
                            readonly: false,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const HeadingText('Paid Date'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            hintText: '$currentDate',
                            readonly: false,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const HeadingText('Paid Time'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Card(
                          elevation: 5.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: CustomDropdown(
                              itemList: list,
                              selectedValue: dropdownValue,
                              onChanged: (String? value) {
                                setState(() {
                                  dropdownValue = value!;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 130, right: 120, top: 1, bottom: 20),
                        child: MaterialButtonDesign(
                          width: 147,
                          height: 60,
                          text: 'Pay Now',
                          onTap: () {
                            String allPin = widget.txt1.text.trim();
                            switch (dropdownValue) {
                              case 'Morning':
                                setState(() {
                                  dropdownValue = 'Morning';
                                  time=1;
                                });
                                break;
                              case 'Evening':
                                setState(() {
                                  dropdownValue = 'Evening';
                                  time = 2;
                                });
                                break;
                              default:
                                setState(() {
                                  dropdownValue = 'null';
                                });
                                break;
                            }
                            debugPrint('time $time');
                            if (_formKey.currentState!.validate()) {
                            installmentPaymentApiMethod.postInstalmentPay(
                                widget.schemeId, widget.schemeName,
                                schemeAmount.toString(), startDate,
                                installmentDuration.toString(), code,
                                customerName, mobileNo.toString(),
                                'online', referenceNumber.text.toString(),
                                currentDate, time.toString(),
                                customerId.toString(), "1",
                                paidAmount.text.toString(),
                                ShopNamePage.id ?? 0 , allPin,
                                totalPayedMonth,balanceAmount,
                                context);
                          }
                            },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
