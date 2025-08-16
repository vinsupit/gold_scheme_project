import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/customer_registration/ui/customer_registration_page.dart';
import 'package:gold_scheme_project/screens/scheme/terms_and_condition/ui/expandable_terms.dart';
import 'package:gold_scheme_project/screens/scheme/terms_and_condition/ui/rounded_checkbox.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';

import '../../customer_registration/ui/mobile_otp_verification.dart';

class TermsAndConditionsPage extends StatefulWidget {
  final bool? press;
  final num? schemeId;
  final String schemeAmount;
  const TermsAndConditionsPage(
      {super.key, this.press, this.schemeId, required this.schemeAmount});

  @override
  State<TermsAndConditionsPage> createState() => _TermsAndConditionsPageState();
}

class _TermsAndConditionsPageState extends State<TermsAndConditionsPage> {
  bool _isChecked = false;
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
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Center(
                child: Card.filled(
                  color: Colors.white,
                  elevation: 10.0,
                  child: SizedBox(
                    width: 500,
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20.0,
                        ),
                        const Text(
                          'Terms and Conditions',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: SizedBox(
                            width: 190,
                            child: Divider(
                              thickness: 2,
                              color: Color(0XFFFF9300),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20.0,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildTerm(
                                  '1. Customers can get NO VA* (upto 18%) only if payments are made every month without default.'),
                              buildTerm(
                                  '2. In case of default, VA benefits will be decreased.'),
                              buildTerm(
                                  '3. Maturity is completion of 11 months.'),
                              buildTerm(
                                  '4. The purchase plan cannot be extended under any circumstances.'),
                              buildTerm(
                                  '5. Customers can buy Jewellery only after completing 11 months.'),
                              buildTerm(
                                  '6. No prevailing offers / discounts are applicable while purchasing jewellery under this Purchase plan.'),
                              buildTerm(
                                  '7. If jewellery weighs over and above the accumulated weight, VA will be charged for the excess quantity. If the VA of the selected jewellery is over and above 18%, the excess VA will be charged.'),
                              buildTerm(
                                  '8. Gold coins can be purchased under this scheme.'),
                              buildTerm(
                                  '9. No cash refund will be permitted under any circumstances.'),
                              buildTerm(
                                  '10. EMAs must be paid before the 10th of every month.'),
                              const ExpandableTerms(),
                              const SizedBox(
                                height: 20.0,
                              ),
                              Row(
                                children: [
                                  RoundedCheckbox(
                                    isChecked: _isChecked,
                                    onChanged: (value) {
                                      setState(() {
                                        _isChecked = value;
                                      });
                                    },
                                  ),
                                  const SizedBox(width: 10.0),
                                  const Text(
                                    'I agree to the terms and conditions',
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Montserrat',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 20.0,
                              ),
                              Center(
                                child: MaterialButtonDesign(
                                  height: 20,
                                  width: 150,
                                  text: 'Join',
                                  onTap: () {
                                    if (_isChecked == true) {
                                      Navigator.of(context).pushReplacement(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  MobileOtpVerification(
                                                    press: widget.press,
                                                    schemeId: widget.schemeId,
                                                    schemeAmount:
                                                        widget.schemeAmount,
                                                  )));
                                    }
                                  },
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Widget buildTerm(String term) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        term,
        style: const TextStyle(fontSize: 16.0, fontFamily: 'Montserrat'),
      ),
    );
  }
}
