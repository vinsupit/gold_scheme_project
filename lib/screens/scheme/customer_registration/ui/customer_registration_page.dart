import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gold_scheme_project/screens/scheme/customer_registration/api/api_services.dart';
import 'package:gold_scheme_project/widgets/card_text_field.dart';
import 'package:gold_scheme_project/widgets/custom_dropdown.dart';
import 'package:gold_scheme_project/widgets/heading_text.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:intl/intl.dart';

class CustomerRegistration extends StatefulWidget {
  final bool? press;
  final num? schemeid;
  final String schemeAmount;
  final TextEditingController txt2;
  final TextEditingController mobileNo;

  const CustomerRegistration(
      {super.key, this.press, this.schemeid, required this.schemeAmount, required this.txt2, required this.mobileNo});

  @override
  State<CustomerRegistration> createState() => _CustomerRegistrationState();
}

class _CustomerRegistrationState extends State<CustomerRegistration> {
  final TextEditingController name = TextEditingController();
  final TextEditingController mobile = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController state = TextEditingController();
  final TextEditingController pincode = TextEditingController();
  final TextEditingController idproofno = TextEditingController();
  final TextEditingController nominee = TextEditingController();
  final TextEditingController schemeAmount = TextEditingController();
  final TextEditingController txt1 = TextEditingController();

  bool isLoading = false;
  bool noSelectedDate = false;
  bool wrongPhone = false;
  bool wrongPhoneLength = false;
  bool verified=false;
  String selectedDateText = '';
  String selectedSchemeText = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  RegistrationApiMethod registrationApiMethod = RegistrationApiMethod();

  void _showDatePicker(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        selectedDateText = formattedDate;
      });
    }
  }

  static const List<String> list = <String>[
    'Aadhaar card',
    'PAN card',
    'Voter Id',
    'Ration Card'
  ];
  String dropdownValue = list.first;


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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10.0, top: 20.0),
                child: Text(
                  'Customer Registration :',
                  style: TextStyle(
                    fontSize: 19,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 25, right: 260),
                child: Divider(
                  thickness: 2,
                  color: Color(0XFFFF9300),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeadingText('Customer Name'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: name,
                            validatorText: 'Enter your Name ',
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ),

                      const HeadingText('Address'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: address,
                            keyboardType: TextInputType.streetAddress,
                            validatorText: 'Enter your Address ',
                          ),
                        ),
                      ),
                      const HeadingText('City'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: city,
                            keyboardType: TextInputType.text,
                            validatorText: 'Enter your City ',
                          ),
                        ),
                      ),
                      const HeadingText('State'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: state,
                            keyboardType: TextInputType.text,
                            validatorText: 'Enter your State ',
                          ),
                        ),
                      ),
                      const HeadingText('Pin Code'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: pincode,
                            keyboardType: TextInputType.number,
                            validatorText: 'Enter your Pincode ',
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6)
                            ],
                          ),
                        ),
                      ),
                      // if(widget.press == true)
                      const HeadingText('Scheme Amount'),
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            readonly: widget.press == true ? true : false,
                            hintText: widget.press == true
                                ? null
                                : widget.schemeAmount,
                            controller: schemeAmount,
                            keyboardType: TextInputType.number,
                            //validatorText: 'Enter Minimum Scheme Amount',
                            //press: widget.press,
                          ),
                        ),
                      ),
                      const HeadingText('Nominee'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: nominee,
                            validatorText: 'Enter your Nomine name ',
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ),
                      const HeadingText('Identity Proof Type'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Card(
                          elevation: 5.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: CustomDropdown(
                              itemList: list,
                              selectedValue: dropdownValue,
                              onChanged: (String? value) {
                                setState(() {
                                  dropdownValue = value!;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      const HeadingText('Id Proof Number'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: idproofno,
                            keyboardType: TextInputType.number,
                            validatorText: 'Enter your Id Proof Number ',
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const HeadingText('Scheme Started Date'),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Card(
                          elevation: 5.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          color: Colors.grey.shade200,
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2.0, horizontal: 10.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      selectedDateText,
                                      style: const TextStyle(
                                        fontSize: 16.0,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  // Calendar icon button
                                  IconButton(
                                    icon: const Icon(
                                      Icons.calendar_today_rounded,
                                      color: Colors.black54,
                                    ),
                                    onPressed: () {
                                      _showDatePicker(context);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (noSelectedDate==true)
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(
                            'Please select a date',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 12.0,
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      const HeadingText('Create Your MPIN'),
                      const SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Center(
                            child: BoxModelInputBox(
                              context: context,
                              controller: txt1,
                            )),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: MaterialButtonDesign(
                          width: 147,
                          height: 50,
                          text: 'JOIN SCHEME  ',
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              String allPin = txt1.text.trim();
                              String mobileNo=widget.mobileNo.text.trim();
                              String otpPin = widget.txt2.text.trim();
                              var type = widget.press == true ? 2 : 1;
                              if (widget.press == true ) {
                                registrationApiMethod.postCustomizedRegister(
                                    schemeAmount.text.toString(),
                                    name.text.toString(),
                                    mobileNo.toString(),
                                    address.text.toString(),
                                    city.text.toString(),
                                    state.text.toString(),
                                    pincode.text.toString(),
                                    nominee.text.toString(),
                                    dropdownValue.toString(),
                                    idproofno.text.toString(),
                                    allPin.toString(),
                                    selectedDateText.toString(),
                                    widget.schemeid.toString(),
                                    type.toString(),
                                    otpPin.toString(),
                                    context);
                              } else {
                                registrationApiMethod.postFixedRegister(
                                    widget.schemeAmount,
                                    name.text.toString(),
                                    mobileNo.toString(),
                                    address.text.toString(),
                                    city.text.toString(),
                                    state.text.toString(),
                                    pincode.text.toString(),
                                    nominee.text.toString(),
                                    dropdownValue.toString(),
                                    idproofno.text.toString(),
                                    allPin.toString(),
                                    selectedDateText.toString(),
                                    widget.schemeid.toString(),
                                    type.toString(),
                                    otpPin.toString(),
                                    context);
                              }
                            }
                            _formKey.currentState!.save();
                          },
                        ),
                      ),
                      const SizedBox(height: 10)],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
