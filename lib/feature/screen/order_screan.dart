import 'package:flutter/material.dart';
import 'package:startup/constans.dart';
import 'package:startup/widget/order_item.dart';

class OrderScrean extends StatelessWidget {
  const OrderScrean({super.key});

  final List<Map<String, String>> orders = const [
    {
      "id": "#345",
      "status": "Delivered",
      "date": "October 26, 2014",
      "price": "\$700",
    },
    {
      "id": "#346",
      "status": "Cancelled",
      "date": "October 14, 2016",
      "price": "\$452",
    },
    {
      "id": "#347",
      "status": "Delivered",
      "date": "July 26, 2017",
      "price": "\$281",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 1,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text("Orders", style: TxtStyle.K24f700wPrimary),
          leading: Icon(Icons.arrow_back_ios, color: KprimaryColor),
          bottom: TabBar(
            indicatorColor: KprimaryColor,
            indicatorWeight: 3,
            labelColor: KprimaryColor,
            unselectedLabelColor: Colors.grey.shade400,
            labelStyle: TxtStyle.K22f700wBrown,
            tabs: [
              Tab(text: "Ongoing"),
              Tab(text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(
              child: Text("Hallo Ongoing", style: TxtStyle.K24f700wPrimary),
            ),

            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return OrderItem(
                  id: orders[index]["id"]!,
                  status: orders[index]["status"]!,
                  date: orders[index]["date"]!,
                  price: orders[index]["price"]!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
