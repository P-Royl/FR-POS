import 'package:flutter/material.dart';

class OrderItemWidget extends StatelessWidget {
  final String name;
  final int quantity;
  final String price;

  const OrderItemWidget({
    super.key,
    required this.name,
    required this.quantity,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name),
      subtitle: Text("$quantity x $price"),
      trailing: const Icon(Icons.delete),
    );
  }
}