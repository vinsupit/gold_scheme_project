import 'package:flutter/material.dart';

class MaterialButtonDesign extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final double? size;
  final Color? color1;
  final Color? color2;
  final bool? loading;
  final void Function() onTap;
  const MaterialButtonDesign(
      {super.key,
      this.color1,
      this.color2,
      this.size,
      required this.height,
      required this.width,
      required this.text,
      required this.onTap,
      this.loading});

  @override
  Widget build(BuildContext context) {
    return loading ?? false
        ? const Center(child: CircularProgressIndicator())
        : Container(
            decoration: const BoxDecoration(
                color: Color(0XFFFF9300),
                borderRadius: BorderRadius.all(Radius.circular(15.0))),
            child: MaterialButton(
              onPressed: onTap,
              height: height,
              minWidth: width,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30.0))),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                    fontSize: size ?? 18.0,
                    color: Colors.white),
              ),
            ),
          );
  }
}
