import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class MyInputBox extends StatelessWidget {
  final BuildContext context;
  final TextEditingController controller;
  const MyInputBox(
      {super.key, required this.context, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      keyboardType: TextInputType.number,
      length: 4,
    submittedPinTheme: const PinTheme(
      width: 48,
      height: 48,
       constraints: BoxConstraints(),
      textStyle: TextStyle(fontSize: 24.0),
    decoration: BoxDecoration(
    border: Border(bottom: BorderSide(color:Color(0XFFFF9300),width: 2.0)),
    ),
    ),
      showCursor: true,
      defaultPinTheme: const PinTheme(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color:Color(0XFFFF9300),width: 2.0)), // Adjust border color as needed
        ),
      ),
      onCompleted: (value) {},
    );
  }
}
