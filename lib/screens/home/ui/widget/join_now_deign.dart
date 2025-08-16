import 'package:flutter/material.dart';
class JoinNow extends StatelessWidget {
  final void Function(int) onNavigationSelected1;
  const JoinNow({super.key, required this.onNavigationSelected1});
  @override
  Widget build(BuildContext context) {
    return
      Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 0, right: 0),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(60),
                topLeft: Radius.circular(0),
                bottomRight: Radius.circular(0),
                bottomLeft: Radius.circular(60)),
            gradient: LinearGradient(
              colors: [Color(0XFFFFF858), Color(0XFFC87242)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          height: 130,
          width: 380,
        ),
        Row(
          children: [
            Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Text(
                    'Gold Saving Schemes \n At Your Finger Tip',
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFFF0000),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(
                      right: 10.0, bottom: 20.0),
                  child: Container(
                    height: 35,
                    width: 130,
                    decoration: const BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.all(
                            Radius.circular(5.0))),
                    child: MaterialButton(
                      onPressed: () {
                        onNavigationSelected1(1);
                      },
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                              Radius.circular(5.0))),
                      child: const Text(
                        'Join Now!',
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                            fontSize: 15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Image.asset(
              'images/pot.png',
              height: 97,
              width: 128,
            )
          ],
        ),
      ],
    );
  }
}
