import 'package:flutter/material.dart';

class Background extends StatelessWidget {
  final Widget child;
  final InkWell? icon;
  const Background({super.key, required this.child, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          Positioned(
              top: 0, right: 0, child: Image.asset('images/Ellipse 2.png')),
          Positioned(
              bottom: 0, left: 0, child: Image.asset('images/Ellipse 3.png')),
          const Padding(
            padding: EdgeInsets.only(top: 40.0,left: 20.0),
            child: SizedBox(
              height: 48.38,
                width: 154,
                child: Image(
                    image: AssetImage(
              'images/logo.png',
            ))),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 300,top: 30.0),
            child: icon,
          ),

          child,
        ],
      ),
    );
  }
}
