import 'package:flutter/material.dart';

class WishlistCardDesign extends StatelessWidget {
  final Image image;
  final String text;
  final Color? color;
  const WishlistCardDesign({super.key, required this.image, required this.text, this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: SizedBox(
        height: 260.0,
        width: 145.0,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              ClipRRect(
                child: Stack(
                  children: [
                    image,
                     Positioned(
                        right: 0,
                        top: 0,
                        child: Padding(
                            padding:
                            const EdgeInsets.only(right: 10.0, top: 10.0),
                            child: Icon(Icons.favorite,color: color ?? Colors.white,)
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                text,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Montserrat',
                    fontSize: 20),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Image.asset('images/rupeeIcon.png'),
                  const SizedBox(width: 10),
                  const Text(
                    '19,999',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat',
                        fontSize: 20),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}