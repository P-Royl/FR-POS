import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Báo cáo')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Doanh thu hôm nay: 25,000,000'),
            SizedBox(height: 20),
            Text('Số order: 120'),
            SizedBox(height: 20),
            Text('Bàn hoạt động: 28/30'),
          ],
        ),
      ),
    );
  }
}