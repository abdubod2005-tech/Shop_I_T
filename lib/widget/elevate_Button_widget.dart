import 'package:flutter/material.dart';
import 'package:startup/constans.dart';

class ElevateButoonWidget extends StatelessWidget {
   ElevateButoonWidget({
    super.key,
    required this.text,
    this.onPressed,
  });
  final String text;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: KprimaryColor,
          fixedSize: Size(double.infinity, 50),
        ),
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 17)),
      ),
    );
  }
}
