import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:http/http.dart' as http;
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import '../../../widgets/box_model_input_box.dart';
import 'change_mapincustomer_page.dart';
import 'confirm_mpin_page.dart';

class MpinSubPage extends StatefulWidget {
  const MpinSubPage({Key? key}) : super(key: key);

  @override
  State<MpinSubPage> createState() => _MpinSubPageState();
}

class _MpinSubPageState extends State<MpinSubPage> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongOtp = false;
  String? customerId;
  TextEditingController otp = TextEditingController();

  Future<void> postMpinSubPage() async {
    String otpCode= otp.text.toString();
    String customerId= PinPage.customerId.toString();
    try {
      String url='$baseUrl/submitotp?cus_id=$customerId&otp=$otpCode';
      http.Response response = await http.post(
        Uri.parse(url),
      );
      if (response.statusCode == 200) {
        debugPrint('MpinSubPage Success');
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) =>
                const ConfirmMpinPage()));
      }
      else if (response.statusCode == 500) {
        setState(() {
          serverErrorMsg = true;
        });
      }
      else {
        debugPrint('failed');
        setState(() {
          wrongOtp = true;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  // String _comingSms = 'Unknown';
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
  //     debugPrint("====>Message: $_comingSms");
  //     // Filter out only the numeric characters from the SMS message
  //     String numericText = _comingSms.replaceAll(RegExp(r'[^0-9]'), '');
  //     otp.text = numericText;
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
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 40),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 150, left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.asset('images/image 14.png')),
                    const Text(
                      'Enter the Verification Code',
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 70.0,right: 70.0,top: 20.0),
                      child: Center(
                        child: Text(
                          'Enter the 4-digit verification code sent to your email',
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
                    Center(
                        child: BoxModelInputBox(
                          context: context,
                          controller: otp,
                        )),
                    // TextFormField(
                    //   decoration: const InputDecoration(
                    //     labelText: 'Enter the OTP',
                    //     border: OutlineInputBorder(),
                    //   ),
                    //   controller: otp,
                    //   keyboardType: TextInputType.text,
                    //   validator: (value) => value == null || value.isEmpty ? 'Enter the OTP' : null,
                    // ),
                    const SizedBox(height: 20),
                    if (wrongOtp == true)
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
                    // const SizedBox(height: 20),
                    const SizedBox(height: 20),
                    Center(
                      child: MaterialButtonDesign(
                        height: 54,
                        width: 150,
                        text: 'Submit',
                        onTap: () async {
                          setState(() {
                            wrongOtp=false;
                            serverErrorMsg = false;
                          });
                          if (_formKey.currentState!.validate()) {
                            await postMpinSubPage();
                          }
                          // else{
                          //   setState(() {
                          //     wrongOtp=true;
                          //   });
                          // }
                        } ,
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
