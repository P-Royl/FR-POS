import 'package:flutter/material.dart';

class KitchenScreen extends StatelessWidget {
  const KitchenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Màn hình bếp')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (_, index) {
          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text('Order #$index'),
              subtitle: const Text('2 Mì quảng, 1 Bia'),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text('HOÀN THÀNH'),
              ),
            ),
          );
        },
      ),
    );
  }
}