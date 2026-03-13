import 'package:flutter/material.dart';

class _Category {
  _Category({required this.name, required this.items, this.isExpanded = false});
  final String name;
  final List<String> items;
  bool isExpanded;
}

class CategoryMenuScreen extends StatefulWidget {
  const CategoryMenuScreen({super.key});

  @override
  State<CategoryMenuScreen> createState() => _CategoryMenuScreenState();
}

class _CategoryMenuScreenState extends State<CategoryMenuScreen> {
  final List<_Category> _categories = [
    _Category(name: 'Fruits', items: ['Apple 🍎', 'Banana 🍌', 'Orange 🍊'], isExpanded: true),
    _Category(name: 'Vegetables', items: ['Carrot 🥕', 'Broccoli 🥦', 'Tomato 🍅']),
    _Category(name: 'Drinks', items: ['Water 💧', 'Coffee ☕', 'Juice 🧃']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Category Menu'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: const [
                Icon(Icons.menu, color: Colors.teal),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Expansion Menu',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    Text(
                      'Using ExpansionPanelList',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: ExpansionPanelList(
                expansionCallback: (index, _) {
                  setState(() {
                    _categories[index].isExpanded = !_categories[index].isExpanded;
                  });
                },
                children: _categories.map((category) {
                  return ExpansionPanel(
                    backgroundColor: Colors.white,
                    headerBuilder: (context, isExpanded) => ListTile(
                      title: Text(
                        category.name,
                        style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
                      ),
                    ),
                    body: Column(
                      children: category.items
                          .map((item) => ListTile(
                                leading: const Icon(Icons.chevron_right, color: Colors.teal),
                                title: Text(item, style: const TextStyle(color: Colors.black87)),
                              ))
                          .toList(),
                    ),
                    isExpanded: category.isExpanded,
                  );
                }).toList(),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'StatefulWidget Management',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
