import 'package:flutter/cupertino.dart';

class CategoryItem {
  final String title;
  final bool hasArrow;
  final IconData? icon;

  CategoryItem({
    required this.title,
    this.hasArrow = false,
    this.icon,
  });
}