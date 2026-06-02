import 'package:flutter/material.dart';

class TableCard extends StatelessWidget {
  final String tableName;

  const TableCard({
    super.key,
    required this.tableName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Center(
        child: Text(tableName),
      ),
    );
  }
}