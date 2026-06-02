import 'package:flutter/material.dart';

import 'product_grid.dart';
import 'search_bar_widget.dart';

class OrderLeftPanel extends StatelessWidget {
  const OrderLeftPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [

        SearchBarWidget(),

        Expanded(
          child: ProductGrid(),
        ),
      ],
    );
  }
}