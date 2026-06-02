import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final bool selected;

  const CategoryItem({
    super.key,
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: selected ? AppColors.primary : Colors.white,
      child: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}