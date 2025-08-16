import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
// import 'package:gold_scheme_project/screens/payment/customer_scheme/ui/customer_scheme_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/card_text_field.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart' as http;

import '../../view_scheme_report/ui/view_scheme_report.dart';

class CustomerCode extends StatefulWidget {
  final int boxId;
  const CustomerCode({super.key, required this.boxId});

  @override
  State<CustomerCode> createState() => _CustomerCodeState();
}

class _CustomerCodeState extends State<CustomerCode> {
  TextEditingController customerCode = TextEditingController();
  final TextEditingController txt1 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool error = false;

  Future postFixedCustomerCode() async {
    String allPin = txt1.text.trim();
    try {
      String url = '$baseUrl/fixedScheme';
      http.Response response = await http
          .post(Uri.parse(url), body: {'customer_code': customerCode.text,'company_id':ShopNamePage.id.toString(),'mpin':allPin});
      if (response.statusCode == 200) {
        debugPrint('customer code api Success');
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => ViewCustomerScheme(
              customerCodeController: customerCode,
              boxId: widget.boxId,
              txt1: txt1,
              pin: allPin,
            )));
      } else if (response.statusCode == 500) {
        setState(() {
          error = true;
        });
        debugPrint('Response body: ${response.body}');
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future postCustomizedCustomerCode() async {
    String allPin = txt1.text.trim();
    try {
      String url = '$baseUrl/customizeScheme';
      http.Response response = await http
          .post(Uri.parse(url), body: {'customer_code': customerCode.text,'company_id':ShopNamePage.id.toString(),'mpin':allPin});
      if (response.statusCode == 200) {
        debugPrint('customer code api Success');
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => ViewCustomerScheme(
              customerCodeController: customerCode,
              boxId: widget.boxId,
              txt1: txt1,
              pin: allPin,
            )));
      } else if (response.statusCode == 500) {
        setState(() {
          error = true;
        });
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBarDesign(
            onTap: () {
              Navigator.pop(context);
            },
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                const Text(
                  'Customer Verification',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 23,
                    decorationThickness: 1.7,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10,),
                Image.asset('images/verify.png',height: 223,width: 223,),

                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Text(
                    'Enter the Customer Code & MPIN',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 18,
                      decorationThickness: 1.7,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(
                  width: 250,
                  child: Divider(
                    thickness: 2.8,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 30, left: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 90,
                          child: Card(
                            color: Colors.white,
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 15.0),
                                child: TextFormField(
                                  textAlign: TextAlign.start,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Enter Your Customer Code';
                                    }
                                    return null;
                                  },
                                  decoration: const InputDecoration(
                                    hintText: 'Enter Code here',
                                    hintStyle: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Montserrat',
                                    ),
                                    border: InputBorder.none,
                                  ),
                                  controller: customerCode,
                                  obscureText: false,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (error == true)
                          const Text(
                            'Invalid customer code. Please try again.',
                            style: TextStyle(color: Colors.red, fontSize: 15),
                          ),
                        const SizedBox(
                          height: 40,
                        ),
                        Center(
                            child: BoxModelInputBox(
                              context: context,
                              controller: txt1,
                            )),
                        const SizedBox(height: 60),
                        Center(
                          child: MaterialButtonDesign(
                              height: 50,
                              width: 100,
                              text: 'LOG IN',
                              onTap: () {
                                setState(() {
                                  error == false;
                                });
                                if (_formKey.currentState!.validate()) {
                                  if (widget.boxId == 1 || widget.boxId == 3) {
                                    postFixedCustomerCode();
                                  } else if (widget.boxId == 2) {
                                    postCustomizedCustomerCode();
                                  }
                                }
                              }),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
