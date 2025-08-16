import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class BoxModelInputBox extends StatelessWidget {
  final BuildContext context;
  final TextEditingController controller;
  final double? length;
  const BoxModelInputBox(
      {super.key, required this.context, required this.controller,this.length});

  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      keyboardType: TextInputType.number,
      length: 6,
      submittedPinTheme:  PinTheme(
        width: 48,
        height: 48,
        constraints: const BoxConstraints(),
        textStyle: const TextStyle(fontSize: 24.0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0XFFFF9300),width: 2.0)
        ),
      ),
      showCursor: true,
      defaultPinTheme:  PinTheme(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0XFFFF9300),width: 2.0)
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter your MPin';
        }
        return null;
      },
      onCompleted: (value) {},
    );
  }
}
