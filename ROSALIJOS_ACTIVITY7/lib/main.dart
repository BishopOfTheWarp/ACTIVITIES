import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ListViewExample(),
    );
  }
}

class ListViewExample extends StatelessWidget {
  const ListViewExample({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> fruits = [
      'Apple',
      'Cebu',
      'Cherry',
      'Vince',
      'Grapes',
      'Cheese',
      'Watermelon',
      'Ham',
      'Strawberry',
      'Mayo'
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('ListView and Scrolling')),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.local_grocery_store),
              title: Text(fruits[index]),
              subtitle: Text('This is item #${index + 1}'),
            ),
          );
        },
      ),
    );
  }
}
