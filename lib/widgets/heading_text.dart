import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  final String title;

  const HeadingText(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 10, bottom: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 19.0,
          fontFamily: 'Montserrat',
          color: Color(0xff2b2b2b),
        ),
      ),
    );
  }
}