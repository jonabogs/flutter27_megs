import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'List Cycle',
      theme: ThemeData(
        primarySwatch: Colors.teal, 
        scaffoldBackgroundColor: Colors.grey[100], 
        cardColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white, 
          elevation: 2,
        ),
      ),
      home: ListCycleScreen(),
    );
  }
}


class ListItem {
  final String title;
  final String description;

  ListItem({
    required this.title,
    required this.description,
  });
}


class ListCycleScreen extends StatelessWidget {

  final List<ListItem> items = [
    ListItem(title: 'Item 1', description: 'This is the first item.'),
    ListItem(title: 'Item 2', description: 'This is the second item.'),
    ListItem(title: 'Item 3', description: 'This is the third item.'),
  ];


  void _handleItemTap(BuildContext context, ListItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You tapped on ${item.title}'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.teal, 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return CustomListTile(
            item: items[index],
            onTap: () => _handleItemTap(context, items[index]),
          );
        },
      ),
    );
  }
}


class CustomListTile extends StatelessWidget {
  final ListItem item;
  final VoidCallback onTap;

  const CustomListTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 2,
      child: ListTile(
        title: Text(
          item.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        subtitle: Text(item.description),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal, size: 18),
        onTap: onTap,
      ),
    );
  }
}
