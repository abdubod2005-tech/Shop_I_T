import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/widget/custom_circale_avatair.dart';
import 'package:startup/widget/custom_text_form_feild.dart';

class CategoryItem {
  final String pathImage;
  final String text;
  final Color color;
  const CategoryItem(this.pathImage, this.text, this.color);
}

final List<CategoryItem> categories = const [
  CategoryItem("assets/images/عنب.png", "Fruits", Color(0xffEDD0FF)),
  CategoryItem("assets/images/Orange.png", "Vegtables", Color(0xffFFD9BA)),
  CategoryItem("assets/images/meet.png", "Meat", Color(0xffFACCCC)),
  CategoryItem("assets/images/fish.png", "Fish", Color(0xffFACCCC)),
  CategoryItem("assets/images/seafoad.png", "Sea Foad", Color(0xffFFE299)),
  CategoryItem("assets/images/juse.png", "Juse", Color(0xffD3E5C4)),
  CategoryItem("assets/images/egg.png", "Egg & Mil", Color(0xffDAF2FC)),
  CategoryItem("assets/images/ice.png", "Ice cream", Color(0xffFFDEF6)),
  CategoryItem("assets/images/cake.png", "Cake", Color(0xffFECA97)),
  CategoryItem("assets/images/fish.png", "Fish", Color(0xffFACCCC)),
  CategoryItem("assets/images/seafoad.png", "Sea Foad", Color(0xffFFE299)),
  CategoryItem("assets/images/juse.png", "Juse", Color(0xffD3E5C4)),
];

class CategoryScrean extends StatelessWidget {
  const CategoryScrean({super.key});
  static String id = "categoryscrean";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 15),
          Text(
            "Categories",
            style: TextStyle(
              color: KprimaryColor,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          CustomTextFormFeild(
            text: "Search",
            icon: Icon(Icons.search),
            prefix: true,
          ),
          const SizedBox(height: 15),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 4,
              ),
              itemBuilder: (context, index) {
                final item = categories[index];
                return CustomCicleAvatar(
                  pathImage: item.pathImage,
                  text: item.text,
                  color: item.color,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
