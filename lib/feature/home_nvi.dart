import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/feature/screen/cart_screan.dart';
import 'package:startup/feature/screen/catrgoryScrean.dart';
import 'package:startup/feature/screen/homeScreen.dart';
import 'package:startup/feature/screen/order_screan.dart';
import 'package:startup/feature/screen/profile_screan.dart';

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int currentIndeax = 0;
  List<Widget> screams = [
    HomeScrean(),
    CategoryScrean(),
    CartScreen(),
    OrderScrean(),
    ProfileScrean(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndeax,
        onTap: (value) {
          setState(() {
            currentIndeax = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: KprimaryColor,
        unselectedItemColor: KtextColor,
        selectedFontSize: 16,
        unselectedFontSize: 12,
        elevation: 0,
        backgroundColor: Colors.transparent,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "shope"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout),
            label: "order",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "Account",
          ),
        ],
      ),
      body: screams[currentIndeax],
    );
  }
}
