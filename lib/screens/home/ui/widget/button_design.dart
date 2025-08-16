import 'package:flutter/material.dart';
class Buttons extends StatelessWidget {
  final String text;
  final void Function() ontap;
  final Color? color;
  const Buttons({super.key, required this.text, required this.ontap, this.color});

  @override
  Widget build(BuildContext context) {
    final Color colors = color ?? const Color(0XFFFF9300);
    return Container(
      decoration:  BoxDecoration(
          color: colors,
          borderRadius:
          const BorderRadius.all(Radius.circular(80.0))),
      width: 124,
      height: 42,
      child: MaterialButton(
        onPressed:ontap,
        shape: const RoundedRectangleBorder(
            borderRadius:
            BorderRadius.all(Radius.circular(80.0))),
        child:  Text(
          text,
          style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'Montserrat',
              fontSize: 18),
        ),
      ),
    );
  }
}
