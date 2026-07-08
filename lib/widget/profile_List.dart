import 'package:flutter/material.dart';
import 'package:startup/constans.dart';

class ProfileListItem extends StatelessWidget {
  ProfileListItem({
    super.key,
    required this.text,
    this.icon,
    this.arrow = true,
  });
  String text;
  IconData? icon; 
  bool? arrow;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: arrow == true ? Icon(Icons.arrow_right) : SizedBox.shrink(),
      title: Text(text, style: TxtStyle.K22f700wBrown),
      leading: Icon(icon, size: 35, color: KtextColor),
    );
  }
}
