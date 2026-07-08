import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/widget/profile_List.dart';

class ProfileScrean extends StatefulWidget {
  const ProfileScrean({super.key});

  @override
  State<ProfileScrean> createState() => _ProfileScreanState();
}

class _ProfileScreanState extends State<ProfileScrean> {
  bool isCheck = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,

        centerTitle: true,
        title: Text("Profile", style: TxtStyle.K24f700wPrimary),
        leading: Icon(Icons.arrow_back_ios, color: KprimaryColor),
      ),
      body: Column(
        spacing: 4,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileListItem(text: "Profile", icon: Icons.person),
          ProfileListItem(text: "Change Password", icon: Icons.key),
          ProfileListItem(text: "My Carde", icon: Icons.card_travel),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Text("App Settings", style: TxtStyle.K24f700wPrimary),
          ),
          SwitchListTile(
            value: isCheck,
            onChanged: (value) {
              setState(() {
                isCheck = value;
              });
            },
            title: Text("Notification", style: TxtStyle.K22f700wBrown),
            secondary: Icon(Icons.notifications, size: 35, color: KtextColor),
            activeTrackColor: KprimaryColor,
            inactiveTrackColor: Colors.grey.shade400,
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text("Languge", style: TxtStyle.K22f700wBrown),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "English",
                  style: TxtStyle.K16f400wBrown.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right_sharp,
                  size: 45,
                  color: KtextColor,
                ),
              ],
            ),
          ),
          ProfileListItem(
            text: "LogOut",
            icon: Icons.logout_sharp,
            arrow: false,
          ),
        ],
      ),
    );
  }
}
