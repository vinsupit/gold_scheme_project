import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../widgets/appbar.dart';
import '../../../../widgets/card_text_field.dart';
import '../../../../widgets/heading_text.dart';
import '../../../../widgets/material_button.dart';
import '../api/api_services.dart';

class MobileOtpVerification extends StatefulWidget {
  final bool? press;
  final num? schemeId;
  final String schemeAmount;
  const MobileOtpVerification(
      {super.key, this.press, this.schemeId, required this.schemeAmount});

  @override
  State<MobileOtpVerification> createState() => _MobileOtpVerificationState();
}

class _MobileOtpVerificationState extends State<MobileOtpVerification> {
  final TextEditingController mobile = TextEditingController();
  final TextEditingController txt1 = TextEditingController();
  final TextEditingController txt2 = TextEditingController();
  RegistrationApiMethod registrationApiMethod = RegistrationApiMethod();
  bool isVerified = false;
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPhone = false;
  bool verified = false;
  bool wrongPhoneLength = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDesign(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20,),
            Center(
              child: SizedBox(
                height: 230,
                width: 230,
                child: Image.asset('images/register.png'),
              ),
            ),

            const SizedBox(
              height: 15,
            ),
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: Center(
                child: Text(
                  textAlign: TextAlign.center,
                  'Please provide your phone number. We will send you a verification code to confirm your identity.',
                  style: TextStyle(
                    fontSize: 17,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Form(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeadingText('Mobile number'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: mobile,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10)
                            ],
                            keyboardType: TextInputType.phone,
                            validatorText: 'Enter your Mobile number',
                          ),
                        ),
                      ),
                      if (wrongPhoneLength == true)
                        const Center(
                          child: SizedBox(
                            height: 40.0,
                            child: Center(
                              child: Text(
                                'Enter the 10 digits Phone Number',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.red, fontSize: 17.0),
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
                                'Enter Your Phone Number',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.red, fontSize: 17.0),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(
                        height: 30,
                      ),
                      Center(
                        child: MaterialButtonDesign(
                          width: 20,
                          height: 50,
                          text: 'Get OTP',
                          onTap: () {
                            setState(() {
                              wrongPhone = false;
                              wrongPhoneLength = false;
                            });
                            if (mobile.text.isNotEmpty &&
                                mobile.text.length == 10) {
                              setState(() {
                                verified = true;
                              });
                              registrationApiMethod.mobileNoVerify(
                                  mobile.text.toString(),widget.schemeAmount,widget.schemeId ,widget.press, mobile ,context);
                            } else if (mobile.text.length != 10) {
                              setState(() {
                                wrongPhoneLength = true;
                              });
                            } else {
                              setState(() {
                                wrongPhone = true;
                              });
                            }
                          },
                        ),
                      ),

                    ],
                  )),
            )
          ],
        ),
      ),
    );
  }
}
