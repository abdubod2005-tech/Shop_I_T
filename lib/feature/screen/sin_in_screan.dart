import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/feature/home_nvi.dart';
import 'package:startup/feature/screen/homeScreen.dart';
import 'package:startup/feature/screen/sin_up_screan.dart';
import 'package:startup/widget/elevate_Button_widget.dart';

import 'package:startup/widget/custom_text_form_feild.dart';

class SignInScrean extends StatelessWidget {
  const SignInScrean({super.key});
  static String id = "SignIn";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios, color: KprimaryColor),
        centerTitle: true,
        title: Text("Sign In", style: TxtStyle.K20fPrimary),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset("assets/images/Sign_in.png", height: 300),
              SizedBox(height: 20),
              Text(
                "Enter your Email and\nPasswoed to access your account",
                style: TxtStyle.K16f400wBrown,
              ),
              SizedBox(height: 20),

              CustomTextFormFeild(text: "Email"),
              SizedBox(height: 20),

              CustomTextFormFeild(
                text: "Password",
                sufic: true,
                icon: Icon(Icons.remove_red_eye, color: KprimaryColor),
              ),
              Text(
                "Forget password",
                style: TxtStyle.K20f400wPrimary,
                textAlign: TextAlign.right,
              ),
              SizedBox(height: 20),
              ElevateButoonWidget(
                text: "Sign in",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeNavigator()),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Dont have an account ?", style: TxtStyle.K16f400wBrown),
                  SizedBox(width: 4),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, SignUpScreen.id);
                    },
                    child: Text("Sign Up", style: TxtStyle.K400primary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
