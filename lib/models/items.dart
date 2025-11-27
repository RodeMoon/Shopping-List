import 'package:shopping_list/models/category.dart';

class Items{
  final String id;
  final String name;
  final int quantity;
  final Category category;

  Items({required this.id, required this.name, required this.quantity, required this.category});
}