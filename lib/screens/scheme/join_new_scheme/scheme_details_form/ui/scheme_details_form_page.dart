import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/card_text_field.dart';
import 'package:gold_scheme_project/widgets/heading_text.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:intl/intl.dart';

class SchemeDetailsForm extends StatefulWidget {
  const SchemeDetailsForm({Key? key}) : super(key: key);

  @override
  State<SchemeDetailsForm> createState() => _SchemeDetailsFormState();
}

class _SchemeDetailsFormState extends State<SchemeDetailsForm> {
  final TextEditingController sscheme = TextEditingController();
  final TextEditingController amount = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController mobile = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController state = TextEditingController();
  final TextEditingController idproof = TextEditingController();
  final TextEditingController idproofno = TextEditingController();
  final TextEditingController nominee = TextEditingController();
  String selectedDateText = '';
  String selectedSchemeText = '';
  static const List<String> list = <String>['One', 'Two', 'Three', 'Four'];
  String dropdownValue = list.first;
  static const List<String> amountList = <String>['1000', '2000', '3000', '4000'];
  String amountDropdownValue = amountList.first;
  static const List<String> proofList = <String>['Aadhaar Card', 'Pan Card', 'Voter ID', 'Passport'];
  String proofDropdownValue = proofList.first;


  void _showDatePicker(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
      setState(() {
        selectedDateText = formattedDate;
      });
    }
  }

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
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10.0, top: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schemes Details :',
                      style: TextStyle(
                        fontSize: 19,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: SizedBox(
                        width: 140,
                        child: Divider(
                          thickness: 2,
                          color: Color(0XFFFF9300),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Container(
                  width: 400,
                  height: 850,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFF7100),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeadingText('Select Scheme'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Card(
                          elevation: 5,
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: dropdownValue,
                                icon: const Icon(Icons.arrow_drop_down_sharp, color: Colors.black54, size: 34),
                                elevation: 16,
                                style: const TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400), // Text style
                                onChanged: (String? value) {
                                  setState(() {
                                    dropdownValue = value!;
                                  });
                                },
                                items: list.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                isExpanded: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const HeadingText('Amount'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Card(
                          elevation: 5,
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: amountDropdownValue,
                                icon: const Icon(Icons.arrow_drop_down_sharp, color: Colors.black54, size: 34),
                                elevation: 16,
                                style: const TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400), // Text style
                                onChanged: (String? value) {
                                  setState(() {
                                    amountDropdownValue = value!;
                                  });
                                },
                                items: amountList.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                isExpanded: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const HeadingText('Name'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: name,
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ),
                      const HeadingText('Email'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                      ),
                      const HeadingText('Mobile'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: mobile,
                            keyboardType: TextInputType.phone,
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
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.only(left: 20, right: 10.0, top: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Additional Information ',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          '(',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          'Optional',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFF0000),
                          ),
                        ),
                        Text(
                          ') :',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: EdgeInsets.only(left: 15),
                      child: SizedBox(
                        width: 300,
                        child: Divider(
                          thickness: 2,
                          color: Color(0XFFFF9300),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Container(
                  width: 400,
                  height: 440,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFF9300),
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeadingText('Date Of Birth'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: Card(
                            elevation: 2.0,
                            color: Colors.grey.shade200,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      selectedDateText,
                                      style: const TextStyle(fontSize: 16.0, color: Colors.black),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.calendar_today_rounded, color: Colors.black54),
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
                      const HeadingText('Identity Proof'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Card(
                          elevation: 5,
                          child: Container(
                            width: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: proofDropdownValue,
                                icon: const Icon(Icons.arrow_drop_down_sharp, color: Colors.black54, size: 34),
                                elevation: 16,
                                style: const TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400), // Text style
                                onChanged: (String? value) {
                                  setState(() {
                                    proofDropdownValue = value!;
                                  });
                                },
                                items: proofList.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                isExpanded: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const HeadingText('Identity Proof Number'),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: SizedBox(
                          width: 400,
                          child: CardTextField(
                            controller: idproofno,
                            keyboardType: TextInputType.text,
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
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 70),
              Padding(
                padding: const EdgeInsets.only(left: 130, right: 120, top: 1, bottom: 20),
                child: MaterialButtonDesign(
                  width: 147,
                  height: 60,
                  text: 'JOIN SCHEME',
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const BottomNavigationBarExample()));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
