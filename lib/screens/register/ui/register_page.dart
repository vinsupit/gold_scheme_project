import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/login/ui/page/login_page.dart';
import 'package:gold_scheme_project/screens/otp/otp_verification_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:gold_scheme_project/widgets/text_form_field.dart';


class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Background(
              icon:  InkWell(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: const Column(
                    children: [
                      Icon(Icons.arrow_circle_left_outlined,size: 40.0,color: Colors.black54,),
                      Text(
                        'Back ',style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      )
                    ],
                  )),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 150, right: 80),
                    child: Text(
                      'Start Exploring...',
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 36,
                          fontWeight: FontWeight.w700,
                          color: Colors.black),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 10),
                    child: Row(
                      children: [
                        Image.asset(
                          'images/user-profile-check.png',
                          height: 18,
                          width: 18,
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          'Join Jewelry World Today!',
                          style: TextStyle(
                              fontSize: 18,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  SizedBox(
                    width: 340,
                    height: 70,
                    child: CardTextFormField(
                      hintText: 'Full name',
                      controller: _nameController,
                      keyboardType: TextInputType.text,
                      prefixIconData: Image.asset('images/user logo.png'),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    width: 340,
                    height: 70,
                    child: CardTextFormField(
                      hintText: 'Email Id',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIconData: Image.asset('images/email.png'),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    width: 340,
                    height: 70,
                    child: CardTextFormField(
                      hintText: 'Mobile Number',
                      controller: _mobileController,
                      keyboardType: TextInputType.phone,
                      prefixIconData: Image.asset('images/phone.png'),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  MaterialButtonDesign(
                    text: 'Submit',
                    height: 53, width: 100, onTap: () {Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const OtpVerification())); },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  RichText(
                    text:  TextSpan(
                      text: ' ',
                      style: const TextStyle(color: Colors.black),
                      children: <TextSpan>[
                        const TextSpan(
                          text: 'Have an account?',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w600,fontFamily: 'Montserrat'
                          ),
                        ),
                        TextSpan(
                          text: ' Log in ',
                          recognizer: TapGestureRecognizer()..onTap = () {Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const LoginPage()));},
                          style: const TextStyle(
                              color: Color(0XFFFF9300),
                              decoration: TextDecoration.underline,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w600,fontFamily: 'Montserrat'
                          ),
                        ),
                        const TextSpan(
                          text: 'now!',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w600,fontFamily: 'Montserrat'
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}