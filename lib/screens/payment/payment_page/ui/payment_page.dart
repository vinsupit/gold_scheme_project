import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/payment/customer_code/ui/customer_code_page.dart';

import 'payment_mobile_verification.dart';


class PaymentTypes extends StatefulWidget {
  const PaymentTypes({super.key});

  @override
  State<PaymentTypes> createState() => _PaymentTypesState();
}

class _PaymentTypesState extends State<PaymentTypes> {
  int boxId=0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 20, right: 120),
                  child: Text(
                    'My Savings Schemes',
                    style: TextStyle(
                        fontSize: 25,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.orange,
                        decorationThickness: 1.5,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat'),

                  ),
                ),
                const SizedBox(height: 38),
                ContainerWithImage(
                    imagePath: 'images/fast-forward.png',
                    onTap: () {
                      setState(() {
                        boxId =1;
                        debugPrint('boxId $boxId ');
                      });
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                      const PaymentMobileVerify(boxId: 1,)));
                    },
                    text: 'Fixed',
                    borderColor: Colors.orange),
                const SizedBox(height: 15),
                ContainerWithImage(
                    onTap: () {
                      setState(() {
                        boxId =2;
                      });
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                      const PaymentMobileVerify(boxId: 2,)));
                    },
                    text: 'Customized',
                    imagePath: 'images/fast-forward.png',
                    borderColor: Colors.orange),
                const SizedBox(height: 15),
                ContainerWithImage(
                    onTap: () {
                      setState(() {
                        boxId =3;
                        debugPrint("boxId : $boxId");
                      });
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                      const PaymentMobileVerify(boxId: 3,)));
                      },
                    imagePath: 'images/fast-forward.png',
                    text: 'Installment',
                    borderColor: Colors.orange),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ));
  }
}

class ContainerWithImage extends StatelessWidget {
  final String text;
  final Color borderColor;
  final String imagePath;
  final VoidCallback onTap;
  const ContainerWithImage({
    super.key,
    required this.text,
    required this.borderColor,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 330,
        height: 65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: borderColor,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Image.asset(
                imagePath,
                width: 30,
                height: 30,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
