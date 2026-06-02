import 'package:flutter/material.dart';

class CategorySidebar extends StatelessWidget {
  const CategorySidebar({super.key});

  @override
  Widget build(BuildContext context) {

    final categories = [
      "TẤT CẢ",
      "ĐỒ UỐNG",
      "MÓN THÊM",
      "LẨU",
      "BEER",
      "SOFT DRINK",
    ];

    return Container(
      width: 220,
      color: Colors.white,
      child: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (_, index) {

          final isSelected = index == 0;

          return Container(
            height: 90,
            color: isSelected
                ? const Color(0xffFF6B00)
                : Colors.white,

            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: Row(
              children: [

                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.blueGrey.shade100,
                  child: Text("${index + 1}"),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Text(
                    categories[index],

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,

                      color: isSelected
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}