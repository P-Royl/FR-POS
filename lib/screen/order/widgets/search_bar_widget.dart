import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Row(
        children: [

          const Icon(Icons.arrow_back_ios),

          const SizedBox(width: 15),

          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm mặt hàng",

                prefixIcon: const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(width: 15),

          const Icon(Icons.qr_code_scanner,
              color: Colors.blue,
              size: 30),

          const SizedBox(width: 20),

          const Icon(Icons.menu_book,
              color: Colors.blue,
              size: 30),
        ],
      ),
    );
  }
}