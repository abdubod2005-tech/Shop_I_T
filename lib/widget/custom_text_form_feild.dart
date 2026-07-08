import 'package:flutter/material.dart';
import 'package:startup/constans.dart';

class CustomTextFormFeild extends StatelessWidget {
  CustomTextFormFeild({
    super.key,
    required this.text,
    this.icon,
    this.prefix = false,
    this.sufic = false,
  });
  final String text;
  Icon? icon;
  bool? prefix;
  bool? sufic;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        suffixIcon: sufic == false ? SizedBox.shrink() : icon,
        prefix: prefix == false ? SizedBox.shrink() : icon,
        filled: true,
        fillColor: KtextfeildColor,
        hintText: text,
        hintStyle: TextStyle(
          color: KhintTextColor,
          fontSize: 20,
          fontWeight: FontWeight.w400,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: KtextfeildColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: KprimaryColor),
        ),
      ),
    );
  }
}
