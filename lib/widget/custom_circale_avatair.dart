import 'package:flutter/material.dart';

class CustomCicleAvatar extends StatelessWidget {
  const CustomCicleAvatar({
    super.key,
    required this.pathImage,
    required this.text,
    required this.color,
  });
  final String pathImage;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 35,
          child: Image.asset(pathImage, height: 40),
        ),
        const SizedBox(height: 6),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xff6D3805),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
