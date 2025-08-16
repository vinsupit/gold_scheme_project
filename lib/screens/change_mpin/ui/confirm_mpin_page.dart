import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart'as http;

import 'change_mapincustomer_page.dart';
import 'mpin_success_page.dart';

class ConfirmMpinPage extends StatefulWidget {
  const ConfirmMpinPage({super.key});

  @override
  State<ConfirmMpinPage> createState() => _ConfirmMpinPageState();
}

class _ConfirmMpinPageState extends State<ConfirmMpinPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController mpin =TextEditingController();
  TextEditingController cmpin=TextEditingController();
  bool isLoading = false;
  bool serverErrorMsg = false;
  bool wrongPin = false;
  bool validator = false;
  bool cvalidator = false;
  bool validation = false;
  Future<void> postChangePinPage() async {
    String mPinNumber= mpin.text.toString();
    String customerId= PinPage.customerId.toString();
    try {
      String url='$baseUrl/submitmpin?cus_id=$customerId&mpin=$mPinNumber';
      http.Response response = await http.post(
        Uri.parse(url),
      );
      if (response.statusCode == 200) {
        debugPrint('ConfirmMpinPage Success');
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) =>
                const SuccessMPin()));
      }
      else if (response.statusCode == 500) {
        setState(() {
          serverErrorMsg = true;
        });
      }
      else {
        debugPrint('failed');
        setState(() {
          wrongPin = true;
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
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Background(
            icon: InkWell(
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
                )
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 100,left: 20.0,right: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Image.asset('images/mpin.png')),
                  const Center(
                    child: Text(
                      'Set MPin',style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat'
                    ),
                    ),
                  ),
                  const Center(
                    child: SizedBox(
                      width: 60,
                      child: Divider(
                        color: Color(0XFFFF9300),
                        thickness: 2,
                      ),
                    ),
                  ),
                  const Text(
                    'MPin',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Montserrat'
                    ),

                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: SizedBox(
                      width: 40,
                      child: Divider(
                        color: Color(0XFFFF9300),
                        thickness: 2,
                      ),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      height: 100,
                      width: 300.0,
                      child: BoxModelInputBox(context: context, controller: mpin),
                    ),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  if (wrongPin == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Center(
                          child: Text(
                            'MPIN and Confirm MPIN do not match.',
                            textAlign: TextAlign.center,
                            style:
                            TextStyle(color: Colors.red, fontSize: 17.0),
                          ),
                        ),
                      ),
                    ),
                  if (serverErrorMsg == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Text(
                          'Server Error',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17.0,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  if (validator == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Text(
                          'Enter your MPIN ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17.0,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  if (validation == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Text(
                          'Please Enter the 6 digit PIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17.0,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  if (cvalidator == true)
                    const Center(
                      child: SizedBox(
                        height: 40.0,
                        child: Text(
                          'Please Enter the 6 digit PIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17.0,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  const Text(
                    'Confirm MPin',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Montserrat'
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: SizedBox(
                      width: 110,
                      child: Divider(
                        color: Color(0XFFFF9300),
                        thickness: 2,
                      ),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      height: 100,
                      width: 300.0,
                      child: BoxModelInputBox(context: context,
                        controller: cmpin,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  Center(
                    child: MaterialButtonDesign(
                        width: 101,
                        height: 54,
                        text: 'Confirm',
                        onTap: () async{
                          // if (_formKey.currentState!.validate()) {
                          //   await postChangePinPage();
                          // }
                          setState(() {
                            validation=false;
                            validator = false;
                            wrongPin = false;
                            serverErrorMsg = false;
                            cvalidator=false;
                          });
                          String pin1 = mpin.text.trim();
                          String pin2 = cmpin.text.trim();
                          if (pin1.isEmpty&&pin2.isEmpty) {
                            setState(() => validator = true);
                          }
                          else if (pin1.length < 6 || pin2.length < 6) {
                            setState(() => validation = true);
                          }
                          else if(pin2.isEmpty){
                            setState(() {
                              cvalidator=true;
                            });
                          }
                          else if (pin1.isNotEmpty && pin2.isNotEmpty) {
                            if (pin1 == pin2) {
                              postChangePinPage();
                            }
                            else {
                              setState(() {
                                wrongPin = true;
                              });
                            }
                          } else {
                            setState(() {
                              serverErrorMsg = true;
                            });
                          }
                        }
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }
}
