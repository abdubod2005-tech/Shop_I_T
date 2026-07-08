import 'package:flutter/material.dart';
import 'package:startup/constans.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({
    super.key,
    required this.id,
    required this.status,
    required this.date,
    required this.price,
  });

  final String id;
  final String status;
  final String date;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 6)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundColor: KprimaryColor,
            child: Icon(Icons.shopping_basket, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Order $id", style: TxtStyle.K22f700wBrown),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    color: status == "Delivered" ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(date, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(price, style: TxtStyle.K20fPrimary),
        ],
      ),
    );
  }
}
