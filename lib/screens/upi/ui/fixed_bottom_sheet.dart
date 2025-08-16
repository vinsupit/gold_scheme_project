import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';

class FixedBottomSheet extends StatelessWidget {
  const FixedBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: const Color(0XFFF0F5FE),
      height:117,
      child: Card(
        elevation: 50.0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(30),
              topLeft: Radius.circular(30),
            ),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(width: 20),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 30.0,
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(Icons.currency_rupee_rounded),
                            Text(
                              '500',
                              style: TextStyle(
                                fontSize: 21,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                  fontFamily: 'Montserrat'
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 6),
                        child: Text(
                          'View Details',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                              fontFamily: 'Montserrat'
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 30),
                    child: MaterialButtonDesign(
                      height: 20,
                      width: 220,
                      text: 'Pay Now',
                      onTap: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => const BottomNavigationBarExample())
                        );
                      },
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}