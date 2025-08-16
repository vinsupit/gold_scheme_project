import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart'as http;

import '../data/PostMPinResponseData.dart';
import 'mpin_subpage.dart';

class PinPage extends StatefulWidget {
  static String? customerId;
  const PinPage({super.key});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPhone = false;
  // String? customerId;
  TextEditingController cusCode = TextEditingController();
  TextEditingController phone = TextEditingController();

  Future<void> postMpinSubPage() async {
    String phoneNumber = phone.text.toString();
    String customerCode = cusCode.text.toString();
    try {
      String url = '$baseUrl/changempin?cus_code=$customerCode&phone=$phoneNumber';
      http.Response response = await http.post(Uri.parse(url));
      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);
        PostMPinResponseData responseData = PostMPinResponseData.fromJson(data);
        setState(() {
          PinPage.customerId = responseData.customerId?.toString();
        });
        debugPrint('API Call Success: Customer ID - ${PinPage.customerId}');
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const MpinSubPage()));
      }
      else if (response.statusCode == 500) {
        setState(() => serverErrorMsg = true);
      }
      else {
        setState(() {
          wrongPhone=true;
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
      setState(() => serverErrorMsg = true);
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Background(
              icon: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Column(
                    children: [
                      Icon(
                        Icons.arrow_circle_left_outlined,
                        size: 30.0,
                        color: Colors.black54,
                      ),
                      Text(
                        'Back ',
                        style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontFamily: 'Montserrat'
                        ),
                      )
                    ],
                  )),
              child: Padding(
                padding: const EdgeInsets.only(top: 100, left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.asset('images/register.png',height: 250,width: 290,),),
                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding:  const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        decoration:  InputDecoration(
                          prefixIcon: Image.asset('images/user logo.png'),
                          hintText: 'Enter Code here',
                          hintStyle:
                          const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),
                          border: const OutlineInputBorder(),
                        ),
                        controller: cusCode,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your customer code';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding:  const EdgeInsets.symmetric(horizontal: 20),
                      child:
                      TextFormField(

                        decoration:  InputDecoration(
                          hintText: 'Enter Number here',
                          prefixIcon: Image.asset('images/phone.png'),
                          hintStyle:
                          const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),
                          border: const OutlineInputBorder(),
                        ),
                        controller: phone,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                        validator: (value) => validatePhoneNumber(value),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (serverErrorMsg == true)
                      const Center(
                        child: SizedBox(
                          height: 40.0,
                          child: Center(
                            child: Text(
                              'Server Error',
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Colors.red, fontSize: 17.0),
                            ),
                          ),
                        ),
                      ),
                    if (wrongPhone == true)
                      const Center(
                        child: SizedBox(
                          height: 40.0,
                          child: Center(
                            child: Text(
                              'Invalid Customer Code or Phone Number',
                              textAlign: TextAlign.center,
                              style:
                              TextStyle(color: Colors.red, fontSize: 17.0),
                            ),
                          ),
                        ),
                      ),
                    // if (ChangeMpinPage.customerId != null) ...[
                    //   Text('Customer ID: ${ChangeMpinPage.customerId}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    // ],
                    const SizedBox(height: 30),
                    Center(
                      child: MaterialButtonDesign(
                        height: 54,
                        width: 170,
                        text: 'Submit',
                        onTap: () async {
                          setState(() {
                            // wrongCode=true;
                          });
                          if (_formKey.currentState!.validate()) {
                            await postMpinSubPage();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? validatePhoneNumber(String? value) {
    if (value!.isEmpty) {
      return 'Enter your Mobile Number';
    }
    if (value.length != 10 || int.tryParse(value) == null) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }
}
