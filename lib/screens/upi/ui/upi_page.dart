import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/upi/ui/fixed_bottom_sheet.dart';
import 'package:gold_scheme_project/screens/upi/ui/top_design.dart';

class UpiPage extends StatefulWidget {
  const UpiPage({super.key});

  @override
  State<UpiPage> createState() => _UpiPageState();
}

class _UpiPageState extends State<UpiPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      backgroundColor: const Color(0XFFF0F5FE),
      bottomSheet: const FixedBottomSheet(),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery
              .of(context)
              .size
              .height,
          width: MediaQuery
              .of(context)
              .size
              .width,
          color: const Color(0XFFFF9300),
          child: Column(
            children: [
              const TopDesign(),
              const SizedBox(height: 20,),
              Expanded(child: Container(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                decoration: const BoxDecoration(
                    color: Color(0XFFF0F5FE),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(60),
                        topRight: Radius.circular(60))
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 30,
                          left: 20,
                          right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Preferred Payment Methods',
                            style: TextStyle(
                                fontSize: 19.0,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                                fontFamily: 'Montserrat'),
                          ),
                          const SizedBox(height: 5,),
                          Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            elevation: 5,
                            child: SizedBox(
                              height: 50,
                              child: Row(
                                children: [
                                  Image.asset('images/gpay.png'),
                                  const SizedBox(width: 20),
                                  const Text(
                                    'UPI - Google Pay',
                                    style: TextStyle(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        fontFamily: 'Montserrat'),
                                  ),
                                  const SizedBox(width: 100),
                                  Image.asset(
                                    'images/Icon.png', color: Colors.grey,),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20,),
                          const Text(
                            'UPI, Cards & More',
                            style: TextStyle(
                                fontSize: 19.0,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                                fontFamily: 'Montserrat'),
                          ),
                          const SizedBox(height: 5,),
                          Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            elevation: 5.0,
                            child: SizedBox(
                              height: 380,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const SizedBox(width: 10),
                                      Image.asset('images/upi.png'),
                                      const SizedBox(width: 20),
                                      const Text(
                                        'UPI',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                            fontFamily: 'Montserrat'),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _upiDesign('Google Pay',
                                            Image.asset('images/gpay.png')),
                                        _upiDesign('Phone Pay',
                                            Image.asset('images/phonePay.png')),
                                        _upiDesign('Paytm',
                                            Image.asset('images/paytm.png')),
                                        _upiDesign('Other UPI',
                                            Image.asset('images/upi.png')),
                                      ],
                                    ),
                                  ),
                                  const Divider(
                                    thickness: 1.3, color: Colors.grey,),
                                  Row(
                                    children: [
                                      const SizedBox(width: 20,),
                                      Image.asset('images/card.png'),
                                      const SizedBox(width: 20),
                                      const Text(
                                        'Card',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                            fontFamily: 'Montserrat'),
                                      ),
                                      const SizedBox(width: 90),
                                      Image.asset('images/cardImage.png'),
                                    ],
                                  ),
                                  const Divider(
                                    thickness: 1.3, color: Colors.grey,),
                                  Row(
                                    children: [
                                      const SizedBox(width: 20,),
                                      Image.asset('images/net.png'),
                                      const SizedBox(width: 20),
                                      const Text(
                                        'Net Banking',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                            fontFamily: 'Montserrat'),
                                      ),
                                      const SizedBox(width: 40),
                                      Image.asset('images/netImage.png'),
                                    ],
                                  ),
                                  const Divider(
                                    thickness: 1.3, color: Colors.grey,),
                                  Row(
                                    children: [
                                      const SizedBox(width: 20,),
                                      Image.asset('images/wallet.png'),
                                      const SizedBox(width: 20),
                                      const Text(
                                        'Wallet',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                            fontFamily: 'Montserrat'),
                                      ),
                                      const SizedBox(width: 90),
                                      Image.asset('images/walletImage.png'),
                                    ],
                                  ),
                                  const Text(
                                    '₹ Upto 40 cashback on Amazon Pay',
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0XFFFF9300),
                                        fontFamily: 'Montserrat'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 50,),
                        ],
                      ),
                    ),
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    ));
  }

  Widget _upiDesign(String text, Image img) {
    return Column(
      children: [
        Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10,)
            ),
            child: img
        ),
        const SizedBox(height: 5,),
        Text(
          text,
          style: const TextStyle(
              fontSize: 10.0,
              fontWeight: FontWeight.w500,
              color: Colors.black,
              fontFamily: 'Montserrat'),
        ),
      ],
    );
  }
}


