import 'package:flutter/material.dart';

enum Categories {
  vegetables, 
  fruits,
  met,
  dairy,
  bakery,
  beverages,
  snacks,
  frozen,
  household,
  others
}

class Category{
  final String title;
  final Color color;

  Category({required this.title, required this.color });
}