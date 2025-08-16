import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/Mpin/ui/mpin_page.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:gold_scheme_project/widgets/my_input_box.dart';


class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final  TextEditingController txt1 =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Background(
          child: Padding(
            padding: const EdgeInsets.only(top: 150.0),
            child: Column(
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
                SizedBox(
                  height: 100,
                  width: 250.0,
                  child: Card(
                    color: Colors.white,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:  MyInputBox(context: context, controller: txt1),
                  ),
                ),
                const SizedBox(
                  height: 30.0,
                ),
                MaterialButtonDesign(width: 101,height: 54,text: 'Confirm  ',onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const MPinPage()));
                },),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
