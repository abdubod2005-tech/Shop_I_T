import 'package:flutter/material.dart';
import 'package:startup/feature/home_nvi.dart';
import 'package:startup/feature/screen/cart_screan.dart';
import 'package:startup/feature/screen/catrgoryScrean.dart';
import 'package:startup/feature/screen/homeScreen.dart';
import 'package:startup/feature/screen/on_boarging_screan.dart';
import 'package:startup/feature/screen/sin_up_screan.dart';
import 'package:startup/feature/screen/sin_in_screan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shop',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Color(0xffFF5E00))),
      routes: {
        SignInScrean.id: (context) => SignInScrean(),
        SignUpScreen.id: (context) => SignUpScreen(),
        BoardingScrean.id: (context) => BoardingScrean(),
        HomeScrean.id: (context) => HomeScrean(),
        CategoryScrean.id: (context) => CategoryScrean(),
      },
      home: BoardingScrean(),
    );
  }
}
//https://github.com/abdubod2005-tech/Shop_I_T.git