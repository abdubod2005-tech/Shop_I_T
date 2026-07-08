import 'package:flutter/material.dart';
import 'package:startup/constans.dart';

class CustomOutlineButton extends StatelessWidget {
 CustomOutlineButton({super.key, required this.text,this.onPressed});
  final String text;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        fixedSize: Size(double.infinity, 50),
        side: BorderSide(color: KprimaryColor),
      ),
      child: Text(text, style: TextStyle(color: KprimaryColor)),
    );
  }
}
