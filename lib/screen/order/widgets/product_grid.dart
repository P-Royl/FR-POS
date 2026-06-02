import 'package:flutter/material.dart';

import '../../../../core/widgets/product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {

    final products = List.generate(
      30,
      (index) => {
        "name": "BUDWEISER",
        "price": "55,000"
      },
    );

    return GridView.builder(
      padding: const EdgeInsets.all(12),

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,

        childAspectRatio: 0.78,

        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),

      itemCount: products.length,

      itemBuilder: (_, index) {
        return ProductCard(
          name: products[index]['name']!,
          price: products[index]['price']!,
        );
      },
    );
  }
}