import 'package:flutter/material.dart';
import 'package:shopping_list/models/items.dart';
import 'package:shopping_list/widgets/new_item.dart';

class Shoppinglist extends StatefulWidget {
  const Shoppinglist({super.key});

  @override
  State<Shoppinglist> createState() => _ShoppinglistState();
}

class _ShoppinglistState extends State<Shoppinglist> {
  final List<Items> _listItems = [];

  void _addNewItem() async {
    final newitem = await Navigator.of(context).push<Items>(
      MaterialPageRoute(builder: (context) => const NewItem()),
    );
    if (newitem == null) {
      return;
    }
    setState(() {
      _listItems.add(newitem);
    });
  }

  void _removeItem(Items item) {
    setState(() {
      _listItems.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pinkLight = const Color(0xFFF8BBD0);
    final pinkMid = const Color(0xFFF06292);
    final pinkDark = const Color(0xFFC2185B);

    Widget content = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: pinkMid),
          const SizedBox(height: 12),
          Text(
            'No items added yet.',
            style: TextStyle(
              color: pinkDark,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Tap + to add something pretty',
            style: TextStyle(color: pinkMid.withOpacity(0.9)),
          ),
        ],
      ),
    );

    if (_listItems.isNotEmpty) {
      content = ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        itemCount: _listItems.length,
        itemBuilder: (context, index) {
          final item = _listItems[index];
          return Dismissible(
            key: ValueKey(item),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) => _removeItem(item),
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              decoration: BoxDecoration(
                color: pinkDark,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Card(
              elevation: 6,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                leading: CircleAvatar(
                  backgroundColor: item.category.color,
                  radius: 26,
                  child: Text(
                    item.category.title[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  item.name,
                  style: TextStyle(
                    color: pinkDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  item.category.title,
                  style: TextStyle(color: pinkMid.withOpacity(0.85)),
                ),
                trailing: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: pinkLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.quantity.toString(),
                    style: TextStyle(
                      color: pinkDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Shopping List'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNewItem,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewItem,
        backgroundColor: pinkMid,
        child: const Icon(Icons.add),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [pinkLight, pinkMid.withOpacity(0.9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.only(top: kToolbarHeight + 24),
        child: SafeArea(
          child: content,
        ),
      ),
    );
  }
}
