import 'package:flutter/material.dart';
import '../tables/table_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard POS'),
      ),
      body: GridView.count(
        crossAxisCount: 3,
        padding: const EdgeInsets.all(20),
        children: [
          _menu(context, 'Quản lý bàn'),
          _menu(context, 'Bếp'),
          _menu(context, 'Kho'),
          _menu(context, 'Báo cáo'),
        ],
      ),
    );
  }

  Widget _menu(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {
        if (title == 'Quản lý bàn') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TableScreen(),
            ),
          );
        }
      },
      child: Card(
        child: Center(
          child: Text(
            title,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}