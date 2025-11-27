import 'package:flutter/material.dart';
import 'package:shopping_list/models/category.dart';

final categories = {
  Categories.vegetables: Category(title: 'Vegetables', color: Colors.green),
  Categories.fruits: Category(title: 'Fruits', color: Colors.red),
  Categories.met: Category(title: 'Meat', color: Colors.brown),
  Categories.dairy: Category(title: 'Dairy', color: Colors.blue),
  Categories.bakery: Category(title: 'Bakery', color: Colors.orange),
  Categories.beverages: Category(title: 'Beverages', color: Colors.purple),
  Categories.snacks: Category(title: 'Snacks', color: Colors.yellow),
  Categories.frozen: Category(title: 'Frozen', color: Colors.cyan),
  Categories.household: Category(title: 'Household', color: Colors.grey),
  Categories.others: Category(title: 'Others', color: Colors.pink),
};
