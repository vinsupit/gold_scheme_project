import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/screens/register/ui/register_page.dart';
import 'package:gold_scheme_project/screens/scheme/monthly_installment/overall_month/overall_month_page.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:gold_scheme_project/widgets/my_input_box.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  TextEditingController txt1=TextEditingController();
  bool pwdVisible = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Background(
        icon: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Column(
            children: [
              Icon(Icons.arrow_circle_left_outlined,
                  size: 40.0, color: Colors.black54),
              Text('Back ',
                  style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.black)),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 170.0),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 80.0, left: 20.0),
                child: Text('Welcome Back ...',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 36,
                        fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 15),
              const Padding(
                padding: EdgeInsets.only(left: 30.0),
                child: Row(
                  children: [
                    Image(image: AssetImage('images/user-profile-check.png')),
                    SizedBox(width: 10),
                    Text('Access your Jewelry World!',
                        style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Montserrat')),
                  ],
                ),
              ),
              const SizedBox(height: 50.0),
              const Padding(
                padding: EdgeInsets.only(right: 90),
                child: Text(
                  'Login With Your MPin ',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w400,
                    fontSize: 18
                  ),
                ),
              ),

              const SizedBox(height: 20.0),
              SizedBox(
                height: 74,
                width: 300.0,
                child: Card(
                  color: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:  BoxModelInputBox(context: context, controller: txt1),
                ),
              ),
              const SizedBox(height: 60.0),
              MaterialButtonDesign(
                width: 137,
                height: 53,
                text: 'LOG IN  ',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const OverallMonthPage())),
              ),
              const SizedBox(height: 30.0),
              InkWell(
                onTap: () {},
                child: const Text('Forgot PIN ?',
                    style: TextStyle(
                        color: Color(0XFFFF9300),
                        decoration: TextDecoration.underline,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat')),
              ),
              const SizedBox(height: 30.0),
              RichText(
                text: TextSpan(
                  text: ' ',
                  style: const TextStyle(color: Colors.black),
                  children: <TextSpan>[
                    const TextSpan(
                      text: 'New to Jewelry World?',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Montserrat'),
                    ),
                    TextSpan(
                      text: ' Sign Up ',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) => const SignupPage())),
                      style: const TextStyle(
                          color: Color(0XFFFF9300),
                          decoration: TextDecoration.underline,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Montserrat'),
                    ),
                    const TextSpan(
                      text: '& Join us',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Montserrat'),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
