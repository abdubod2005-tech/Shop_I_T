import "package:flutter/material.dart";
import "package:startup/constans.dart";
import "package:startup/feature/screen/sin_in_screan.dart";
import "package:startup/feature/screen/sin_up_screan.dart";
import "package:startup/widget/elevate_Button_widget.dart";

class BoardingScrean extends StatelessWidget {
  const BoardingScrean({super.key});
  static String id = "Boarding";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset("assets/images/On_boarding.png", height: 300),
                SizedBox(height: 40),
                Text(
                  "Welcome to our app",
                  style: TxtStyle.K20f400wPrimary,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Text(
                  "Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour ",
                  style: TxtStyle.K16f400wBrown,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                ElevateButoonWidget(
                  text: "Sign up",
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => SignUpScreen()),
                    );
                  },
                ),
                SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignInScrean()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(double.infinity, 50),
                    side: BorderSide(color: KprimaryColor),
                  ),
                  child: Text(
                    "Sign in",
                    style: TextStyle(color: KprimaryColor),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
