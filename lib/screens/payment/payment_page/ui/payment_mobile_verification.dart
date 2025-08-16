import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/payment/payment_page/ui/payment_otp_verify.dart';
import 'package:gold_scheme_project/screens/report/ui/report_otp_verify.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart' as http;

class PaymentMobileVerify extends StatefulWidget {
  final int boxId;
  const PaymentMobileVerify({super.key, required this.boxId});
  @override
  State<PaymentMobileVerify> createState() => _PaymentMobileVerifyState();
}

class _PaymentMobileVerifyState extends State<PaymentMobileVerify> {
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPhone = false;
  bool validator = false;
  bool validation = false;
  bool mobileValidation = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController mobileController = TextEditingController();

  Future<void> postPaymentMobileVerify() async {
    String phoneNumber = mobileController.text.toString();
    String cId = ShopNamePage.id.toString();
    try {
      String url =
          '$baseUrl/paymentverification?phone=$phoneNumber&company_id=$cId';
      http.Response response = await http.post(
        Uri.parse(url),
      );
      if (response.statusCode == 200) {
        debugPrint('postPaymentMobileVerify Success');
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) =>
                PaymentOtpVerify(mobileController: phoneNumber, boxId: widget.boxId,)));
      } else if (response.statusCode == 500) {
        setState(() {
          serverErrorMsg = true;
        });
      } else {
        debugPrint('failed');
        setState(() {
          wrongPhone = true;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  String? validatePhoneNumber(String? value) {
    if (value!.isEmpty) {
      return 'Enter your Mobile Number';
    }
    if (value.length != 10 || int.tryParse(value) == null) {
      return 'Please enter a valid 10-digit phone number';
    }
    return null;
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
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const Center(
                    child: Text(
                      "Please provide  your phone number. We'll send you a verification code to confirm your identity. ",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF646464),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Row(
                    children: [
                      Padding(
                        padding:
                        EdgeInsets.only(left: 40, right: 10.0, top: 10.0),
                        child: Text(
                          "Country",
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF505050),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                        EdgeInsets.only(left: 30, right: 10.0, top: 10.0),
                        child: Text(
                          "Phone Number",
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF505050),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 80,
                    width: 350,
                    child: Card.filled(
                      color: Colors.white,
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                // shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage('images/flag.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const VerticalDivider(
                              thickness: 1,
                              width: 20,
                              color: Colors.grey,
                            ),
                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.phone,
                                textAlign: TextAlign.start,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter Your Phone number';
                                  }
                                  return null;
                                },
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Enter phone number',
                                  hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                                controller: mobileController,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  if (wrongPhone == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Text(
                          'Wrong Phone Number',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.red,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),
                  Center(
                    child: MaterialButtonDesign(
                        height: 40,
                        width: 220,
                        text: 'Next',
                        onTap: () async {
                          setState(() {
                            validator = false;
                            wrongPhone = false;
                            serverErrorMsg = false;
                            mobileValidation = false;
                          });
                          if (_formKey.currentState!.validate()) {
                            postPaymentMobileVerify();
                            // debugPrint('Api success');
                          } else if (mobileController.text.isNotEmpty) {
                            setState(() {
                              mobileValidation = true;
                            });
                          }
                        }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
