import 'package:flutter/material.dart';
import 'package:shopping_list/widgets/shoppingList.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        brightness: Brightness.light,
        colorSchemeSeed: const Color.fromARGB(255, 194, 136, 221)
      ),
      title: 'Material App',
      home: Shoppinglist()
    );
  }
}