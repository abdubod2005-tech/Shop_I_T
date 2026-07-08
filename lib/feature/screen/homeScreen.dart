import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/feature/screen/catrgoryScrean.dart';
import 'package:startup/widget/custom_circale_avatair.dart';
import 'package:startup/widget/customcontainer.dart';

class HomeScrean extends StatelessWidget {
  HomeScrean({super.key});
  static String id = "HomeScrean";
  final List<Item> items = const [
    Item("assets/images/apple.png", "Red Apple", 4.99),
    Item("assets/images/bnana.png", "Orginal Banana", 5.99),
    Item("assets/images/apple.png", "Red Apple", 4.99),
    Item("assets/images/bnana.png", "Orginal Banana", 5.99),
  ];
  List<String> imagePath = [
    "assets/images/عنب.png",
    "assets/images/Orange.png",
    "assets/images/meet.png",
    "assets/images/fish.png",
    "assets/images/seafoad.png",
    "assets/images/juse.png",
    "assets/images/egg.png",
  ];
  List<String> tittle = [
    "Fruits",
    "Vegtables",
    "Meat",
    "Fish",
    "Sea Foad",
    "Juse",
    "Egg & Mil",
  ];
  List<Color> clor = [
    Color(0xffEDD0FF),
    Color(0xffFFD9BA),
    Color(0xffFACCCC),
    Color(0xffFACCCC),
    Color(0xffFFE299),
    Color(0xffD3E5C4),
    Color(0xffDAF2FC),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                "assets/images/HomePage.png",
                height: 190,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Categories", style: TxtStyle.K22f700wBrown),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, CategoryScrean.id);
                    },
                    child: Text("See All", style: TxtStyle.K400primary),
                  ),
                ],
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  scrollDirection: Axis.horizontal,
                  itemCount: tittle.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomCicleAvatar(
                        pathImage: imagePath[index],
                        color: clor[index],
                        text: tittle[index],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Popular deals", style: TxtStyle.K22f700wBrown),
                  Text("See All", style: TxtStyle.K400primary),
                ],
              ),
              SizedBox(
                height: 185,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: CustomContainer(
                        pathImage: item.pathImage,
                        textImage: item.textImage,
                        price: item.price,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Item {
  final String pathImage;
  final String textImage;
  final double price;
  const Item(this.pathImage, this.textImage, this.price);
}
