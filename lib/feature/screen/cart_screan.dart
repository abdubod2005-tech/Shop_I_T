import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/widget/custom_continar_cart.dart';
import 'package:startup/widget/elevate_Button_widget.dart';

class Item {
  final String image;
  final String title;
  final double price;
  const Item(this.image, this.title, this.price);
}

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final List<Item> items = const [
    Item('assets/images/apple.png', 'Apple', 22),
    Item('assets/images/avocado.png', 'Avocado', 44),
    Item('assets/images/apple.png', 'Apple', 22),
    Item('assets/images/avocado.png', 'Avocado', 44),
    Item('assets/images/apple.png', 'Apple', 22),
    Item('assets/images/avocado.png', 'Avocado', 44),
    Item('assets/images/apple.png', 'Apple', 22),
    Item('assets/images/avocado.png', 'Avocado', 44),
    Item('assets/images/apple.png', 'Apple', 22),
    Item('assets/images/avocado.png', 'Avocado', 44),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Cart', style: TextStyle(color: KprimaryColor)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: KprimaryColor),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return CustomCart(
                  imagePath: item.image,
                  title: item.title,
                  price: item.price,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevateButoonWidget(text: "CheckOut", onPressed: () {}),
            ),
          ),
        ],
      ),
    );
  }
}
