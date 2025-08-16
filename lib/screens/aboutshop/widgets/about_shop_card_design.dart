import 'package:flutter/material.dart';

class AboutShopCardDesign extends StatelessWidget {
  final double height;
  final String heading;
  final Widget child;
  final String? image;

  const AboutShopCardDesign({
    Key? key,
    required this.height,
    required this.heading,
    required this.child,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card.filled(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5.0,
        child: SizedBox(
          height: height,
          width: 350,
          child: Column(
            children: [
              const SizedBox(height: 20),
              if (image != null)
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Image.network(image!, fit: BoxFit.cover),
                  ),
                ),
              Text(
                heading,
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  color: Color(0XFF666666),
                ),
              ),
              const SizedBox(
                width: 80,
                child: Divider(
                  height: 10,
                  color: Color(0XFFFF9300),
                  thickness: 2,
                ),
              ),
              const SizedBox(height: 20),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
