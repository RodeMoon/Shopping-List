import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shopping_list/data/categories.dart';
import 'package:shopping_list/models/category.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_list/models/items.dart';

class NewItem extends StatefulWidget {
  const NewItem({super.key});

  @override
  State<NewItem> createState() => _NewItemState();
}

class _NewItemState extends State<NewItem> {
  final _formKey = GlobalKey<FormState>();
  String _nameInput = '';
  int _quantityInput = 1;
  var _selectedCategory = categories[Categories.fruits];
  bool _isSubmitting = false;

  void _saveItem() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _isSubmitting = true;
      });

      final url = Uri.https(
        'flutter-apps-872f9-default-rtdb.firebaseio.com',
        'shopping-list.json',
      );
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': _nameInput,
          'quantity': _quantityInput,
          'category': _selectedCategory!.title,
        }),
      );
      final Map<String, dynamic> responseData = json.decode(response.body);

      if (!context.mounted) return;
      Navigator.of(context).pop(
        Items(
          id: responseData['name'],
          name: _nameInput,
          quantity: _quantityInput,
          category: _selectedCategory!,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pinkGrad = LinearGradient(
      colors: [Colors.pink.shade50, Colors.pink.shade100],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: Colors.pink.shade50,
      contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.pink.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.pinkAccent),
        borderRadius: BorderRadius.circular(12),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.redAccent),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Item'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: pinkGrad),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 600),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 8,
                color: Colors.white.withOpacity(0.95),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          decoration: inputDecoration.copyWith(
                            labelText: 'Item name',
                            labelStyle: TextStyle(color: Colors.pink.shade700),
                            counterStyle: TextStyle(
                              color: Colors.pink.shade400,
                            ),
                          ),
                          keyboardType: TextInputType.name,
                          maxLength: 50,
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty ||
                                value.trim().length > 50) {
                              return 'Please enter a valid name (max. 50 characters).';
                            }
                            return null;
                          },
                          onSaved: (value) {
                            _nameInput = value!;
                          },
                        ),
                        SizedBox(height: 12),
                        TextFormField(
                          decoration: inputDecoration.copyWith(
                            labelText: 'Quantity',
                            labelStyle: TextStyle(color: Colors.pink.shade700),
                          ),
                          initialValue: _quantityInput.toString(),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty ||
                                int.tryParse(value) == null ||
                                int.parse(value) <= 0) {
                              return 'Please enter a valid positive number.';
                            }
                            return null;
                          },
                          onSaved: (value) {
                            _quantityInput = int.parse(value!);
                          },
                        ),
                        SizedBox(height: 12),
                        DropdownButtonFormField<Category>(
                          value: _selectedCategory,
                          decoration: inputDecoration.copyWith(
                            labelText: 'Category',
                            labelStyle: TextStyle(color: Colors.pink.shade700),
                          ),
                          items: [
                            for (final mycategory in categories.entries)
                              DropdownMenuItem(
                                value: mycategory.value,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 16,
                                      height: 16,
                                      decoration: BoxDecoration(
                                        color: mycategory.value.color,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(mycategory.value.title),
                                  ],
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value!;
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: _isSubmitting ? null : _saveItem,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pinkAccent,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 4,
                              ),
                              child: _isSubmitting
                                  ? SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(),
                                    )
                                  : const Text('Add Item'),
                            ),
                            SizedBox(width: 12),
                            TextButton(
                              onPressed: () {
                                _formKey.currentState!.reset();
                                setState(() {
                                  _selectedCategory =
                                      categories[Categories.fruits];
                                  _quantityInput = 1;
                                });
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.pinkAccent,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                              ),
                              child: Text('Clear'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
