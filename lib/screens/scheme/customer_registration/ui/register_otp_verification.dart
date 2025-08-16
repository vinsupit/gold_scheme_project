import 'package:flutter/material.dart';
import '../../../../widgets/box_model_input_box.dart';
import '../../../../widgets/material_button.dart';
import 'customer_registration_page.dart';

class RegisterOTPVerification extends StatefulWidget {
  final bool? press;
  final num? schemeId;
  final String schemeAmount;
  final TextEditingController mobileNo;
  const RegisterOTPVerification(
      {super.key,
        this.press,
        this.schemeId,
        required this.schemeAmount,
        required this.mobileNo});

  @override
  State<RegisterOTPVerification> createState() =>
      _RegisterOTPVerificationState();
}

class _RegisterOTPVerificationState extends State<RegisterOTPVerification> {
  final TextEditingController txt1 = TextEditingController();
  bool isVerified = false;
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPhone = false;
  bool verified = false;
  bool wrongPhoneLength = false;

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
  //     if (comingSms != null && comingSms.length >= 46) {
  //       setState(() {
  //         _comingSms = comingSms!;
  //         txt1.text = _comingSms.substring(39, 46);
  //       });
  //       debugPrint("====>Message: $_comingSms");
  //     }
  //   } on PlatformException {
  //     debugPrint('Failed to get Sms.');
  //   }
  // }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.only(top: 80, left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'OTP Verification',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                ),
                const SizedBox(
                  height: 60.0,
                ),
                Center(child: Image.asset('images/image 14.png')),
                const Center(
                  child: Text(
                    'Enter the Verification Code',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Montserrat',
                      color: Colors.black,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 70.0, right: 70.0, top: 20.0),
                  child: Center(
                    child: Text(
                      'Enter the 6-digit verification code sent to your Mobile Number',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat',
                        color: Colors.black,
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
                        controller: txt1,
                      )),
                ),
                const SizedBox(height: 20),
                Center(
                  child: MaterialButtonDesign(
                    height: 54,
                    width: 150,
                    text: 'Submit',
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => CustomerRegistration(
                              press: widget.press,
                              schemeid: widget.schemeId,
                              schemeAmount: widget.schemeAmount,
                              txt2: txt1,
                              mobileNo: widget.mobileNo,
                            )));
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
