import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/terms_and_condition/ui/terms_and_conditions_page.dart';

import 'package:gold_scheme_project/widgets/material_button.dart';
class SchemeCardDesign extends StatefulWidget {
  final String text;
  final String duration;
  final String amount;
  final num? schemeId;
  final void Function() fixedonTap;
  final void Function() customizedonTap;
  const SchemeCardDesign({super.key, required this.text,required this.duration,
    required this.amount,this.schemeId, required this.fixedonTap, required this.customizedonTap});

  @override
  State<SchemeCardDesign> createState() => _SchemeCardDesignState();
}

class _SchemeCardDesignState extends State<SchemeCardDesign> {

  @override
  Widget build(BuildContext context) {
    return  Card(
      margin: const EdgeInsets.only(left: 10, right: 0, top: 20),
      color: Colors.transparent,
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        height: 200.0,
        width: 30,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white
        ),
        child:  Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0,left: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            widget.text,
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2B2B2B),
                            )
                        ),
                        const SizedBox(height: 14,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text:  TextSpan(
                                  text:'Duration :  ${widget.duration}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFFF7100),
                                  ),
                                  children: const [
                                    TextSpan(
                                      text: '',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w600,
                                        color: Colors.red,
                                      ),
                                    )
                                  ]
                              ),

                            ),
                            Text(
                              'Amount : ${widget.amount} ',
                              style: const TextStyle(
                                fontSize: 18,
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFFF7100),
                              ),
                            ),
                            const SizedBox(
                              height: 3.0,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                      ],
                    ),
                  ),
                  const SizedBox(width: 80),
                  Column(
                    children: [
                      Image.asset('images/gold.png',height:90.0,),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MaterialButtonDesign(height: 40, width: 123, text: 'Fixed', onTap:widget.fixedonTap,),
                  MaterialButtonDesign(height: 40, width: 123, text: 'Customized', onTap: widget.customizedonTap),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}