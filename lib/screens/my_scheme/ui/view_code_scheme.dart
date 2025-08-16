import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/my_scheme/ui/my_scheme_page.dart';
import 'package:gold_scheme_project/screens/my_scheme/ui/myscheme_subpage.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart'as http;



class OTPInputWidget extends StatefulWidget {
  final String? mobileController;

  const OTPInputWidget({Key? key,
     this.mobileController,
  }) : super(key: key);

  @override
  _OTPInputWidgetState createState() => _OTPInputWidgetState();
}

class _OTPInputWidgetState extends State<OTPInputWidget> {
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPhone = false;
  bool validator = false;
  bool validation = false;
  bool mobileValidation = false;
  final TextEditingController text1 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  Future<void> postSubmitCusCodeOtp() async {
    String phoneNumber = widget.mobileController.toString();
    String cId = ShopNamePage.id.toString();
    String otpNo=text1.text.toString();
    try {
      String url = '$baseUrl/submitcuscodeotp?phone=$phoneNumber&company_id=$cId&otp=$otpNo';
      http.Response response = await http.post(
        Uri.parse(url),
      );
      if (response.statusCode == 200) {
        debugPrint('postSchemeCuscodePage Success');
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) => ProfileSubPage(mobileNumber: widget.mobileController.toString(),)));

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

  String _comingSms = 'Unknown';
  @override
  void initState() {
    super.initState();
    // initSmsListener();
  }

  // Future<void> initSmsListener() async {
  //   String? comingSms;
  //   try {
  //     comingSms = await AltSmsAutofill().listenForSms;
  //   } on PlatformException {
  //     comingSms = 'Failed to get Sms.';
  //   }
  //   if (!mounted) return;
  //   setState(() {
  //     _comingSms = comingSms!;
  //     print("====>Message: $_comingSms");
  //     if (_comingSms.length >= 46) {
  //       text1.text = _comingSms.substring(39, 46);
  //     }
  //   });
  // }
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
                padding: const EdgeInsets.only(top: 110, left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.asset('images/image 14.png')),
                    const Center(
                      child: Text(
                        'Enter the Verification Code',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 70.0,right: 70.0,top: 20.0),
                      child: Center(
                        child: Text(
                          'Enter the 6-digit verification code sent to your Mobile Number',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 80,
                      child: Center(
                          child: BoxModelInputBox(
                            context: context,
                            controller: text1,
                          )),
                    ),
                    const SizedBox(height: 20),
                    if (wrongPhone == true)
                      const Center(
                        child: SizedBox(
                          height: 30.0,
                          child: Text(
                            'Invalid OTP',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    Center(
                      child: MaterialButtonDesign(
                        height: 54,
                        width: 150,
                        text: 'Submit',
                        onTap: () async {
                          setState(() {
                            serverErrorMsg = false;
                          });
                          if (_formKey.currentState!.validate()) {
                            postSubmitCusCodeOtp();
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
}
