import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/feature/home_nvi.dart';
import 'package:startup/feature/screen/homeScreen.dart';
import 'package:startup/widget/elevate_Button_widget.dart';
import 'package:startup/widget/custom_text_form_feild.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  static String id = "SignUp";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios, color: KprimaryColor),
        centerTitle: true,
        title: Text("Sign Up", style: TxtStyle.K20fPrimary),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset("assets/images/Sign_up.png", height: 300),
              SizedBox(height: 20),
              Text(
                "Please enter your information to\n create an account",
                style: TextStyle(
                  color: KtextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20),

              CustomTextFormFeild(text: "Email"),
              SizedBox(height: 20),

              CustomTextFormFeild(
                text: "Password",
                sufic: true,
                icon: Icon(Icons.remove_red_eye, color: KprimaryColor),
              ),
              SizedBox(height: 20),
              CustomTextFormFeild(
                text: "Confirm Password",
                sufic: true,
                icon: Icon(Icons.remove_red_eye, color: KprimaryColor),
              ),

              SizedBox(height: 20),
              ElevateButoonWidget(
                text: "Sign up",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeNavigator()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
