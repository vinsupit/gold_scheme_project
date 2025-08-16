import 'package:flutter/material.dart';

class TopDesign extends StatelessWidget {
  const TopDesign({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 10, top: 20),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(
                height: 69.0,
                width: 69,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/g2.png'),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sree Kumaran',
                    style: TextStyle(
                        fontSize: 21.0,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontFamily: 'Montserrat'),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Image.asset('images/Icon.png'),
                      const SizedBox(width: 5),
                      const Text(
                        'Razorpay Trusted Business',
                        style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            fontFamily: 'Montserrat'),
                      ),
                    ],
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 40, bottom: 20),
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: const Column(
                    children: [
                      Icon(Icons.arrow_circle_left_outlined,
                          size: 25.0, color: Colors.white),
                      Text('Back ',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontFamily: 'Montserrat')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
