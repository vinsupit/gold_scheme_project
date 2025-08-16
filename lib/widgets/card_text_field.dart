import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CardTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final Image? prefixIconData;
  final IconButton? suffixIconData;
  final Image? prefixImage;
  final String? validatorText;
  final List<TextInputFormatter>? inputFormatters;
  final bool? readonly;
  final bool? press;
  final bool? enabled;

  const CardTextField({
    super.key,
    this.hintText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.prefixIconData,
    this.suffixIconData,
    this.prefixImage, this.validatorText, this.inputFormatters, this.readonly, this.press,this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade200,
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: TextFormField(
          enabled: readonly ?? true,
          textAlign: TextAlign.start,
          validator: (value) {
              if ( value == null || value.isEmpty) {
                return validatorText;
              }
              return null;
          },
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              fontFamily: 'Montserrat',
            ),
            border: InputBorder.none,
            prefixIcon: prefixIconData,
            suffixIcon: suffixIconData,
          ),
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
        ),
      ),
    );
  }
}