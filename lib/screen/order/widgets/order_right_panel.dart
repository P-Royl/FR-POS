import 'package:flutter/material.dart';

import 'cart_section.dart';
import 'customer_info_bar.dart';
import 'order_bottom_bar.dart';

class OrderRightPanel extends StatelessWidget {
  const OrderRightPanel({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      color: Colors.white,

      child: Column(
        children: const [

          CustomerInfoBar(),

          Expanded(
            child: CartSection(),
          ),

          OrderBottomBar(),
        ],
      ),
    );
  }
}