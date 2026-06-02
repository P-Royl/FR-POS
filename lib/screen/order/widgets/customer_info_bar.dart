import 'package:flutter/material.dart';

class CustomerInfoBar extends StatelessWidget {
  const CustomerInfoBar({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 100,

      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Row(
        children: [

          const Icon(Icons.table_restaurant),

          const SizedBox(width: 10),

          const Text(
            "B.1",

            style: TextStyle(
              fontSize: 24,
            ),
          ),

          const SizedBox(width: 25),

          const Text(
            "Vị trí A",

            style: TextStyle(
              fontSize: 24,
            ),
          ),

          const Spacer(),

          _box(Icons.attach_money, "Giá niêm yết"),

          const SizedBox(width: 10),

          _box(Icons.person, "Khách lẻ"),

          const SizedBox(width: 10),

          _box(Icons.shopping_cart, "Bán trực tiếp"),
        ],
      ),
    );
  }

  Widget _box(IconData icon, String title) {

    return Container(
      width: 180,
      height: 90,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(icon,
              color: Colors.orange),

          const SizedBox(height: 8),

          Text(title),
        ],
      ),
    );
  }
}